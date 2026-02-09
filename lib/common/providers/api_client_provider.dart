import 'dart:math';

import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:talker/talker.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';

import 'package:adiyogi/common/utils/api_helper_util.dart';

part 'api_client_provider.g.dart';

/// Dedicated Talker instance for network logs, so they can be
/// filtered separately in the Talker UI.
final networkLog = Talker();

// ── Dio provider ────────────────────────────────────────────────────

@Riverpod(keepAlive: true)
Dio apiClient(Ref ref) {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

  // ── Request / Response / Error interceptors ─────────────────────
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Merge default headers with request-level headers.
        var headers = {...options.headers};

        // TODO: Add domain-specific headers here when auth is integrated.
        // Example (following miracle-app pattern):
        //
        // final baseDomain = options.uri.origin;
        // if (ApiHelperUtil.isAdiyogiDomain(baseDomain)) {
        //   headers = {
        //     'Authorization': 'Bearer ${userProfile.accessToken}',
        //     'X-PLATFORM': Platform.isAndroid ? 'android' : 'ios',
        //     ...headers,
        //   };
        // }

        options.headers = headers;
        return handler.next(options);
      },
      onResponse: (response, handler) {
        return handler.next(response);
      },
      onError: (DioException err, handler) async {
        return _handleErrorWithRetry(
          err: err,
          handler: handler,
          dio: dio,
          ref: ref,
        );
      },
    ),
  );

  // TODO: Add FirebasePerformanceInterceptor for prod builds
  // if (EnvironmentConfig.isProd) {
  //   dio.interceptors.add(FirebasePerformanceInterceptor());
  // }

  // ── Network logging via Talker ──────────────────────────────────
  dio.interceptors.add(
    TalkerDioLogger(
      talker: networkLog,
      settings: const TalkerDioLoggerSettings(
        printResponseData: true,
        printRequestData: true,
        printResponseHeaders: false,
        printRequestHeaders: true,
        printErrorData: true,
        printResponseMessage: true,
        printErrorMessage: true,
      ),
    ),
  );

  return dio;
}

// ── Retry helpers ───────────────────────────────────────────────────

/// Determines if the [error] is something that could succeed on retry
/// (network hiccups, 5xx server errors).
bool _isRetryableError(DioException error) {
  if (error.type == DioExceptionType.connectionTimeout ||
      error.type == DioExceptionType.sendTimeout ||
      error.type == DioExceptionType.receiveTimeout ||
      error.type == DioExceptionType.connectionError) {
    return true;
  }

  final statusCode = error.response?.statusCode;
  final isServerError = statusCode != null && statusCode >= 500;

  // Guard against specific 500s that should NOT be retried.
  // (Following miracle-app pattern — add app-specific filters here.)
  if (isServerError) {
    try {
      final errorType = error.response?.data?['type'];
      if (errorType != null) {
        // Example: server returns a structured error that means
        // "resource not found" rather than a transient failure.
        // if (errorType == 'error.some/specific-type') return false;
      }
    } catch (_) {
      // Response body isn't the expected JSON — don't retry.
      return false;
    }
  }

  return isServerError;
}

/// Exponential backoff with random jitter.
int _calculateBackoff(int attempt) {
  const baseDelay = 1000; // 1 s
  const maxDelay = 5000; // 5 s
  final exponentialDelay = (baseDelay * pow(2, attempt)).toInt();
  final jitter = Random().nextInt(100);
  return min(exponentialDelay, maxDelay) + jitter;
}

/// Recursive retry handler attached to the main Dio error interceptor.
Future<void> _handleErrorWithRetry({
  required DioException err,
  required ErrorInterceptorHandler handler,
  required Dio dio,
  required Ref ref,
}) async {
  // Default retry count is 0 (no retries) unless the caller sets it via
  // the `*WithRetry` extension methods.
  final retryCount = err.requestOptions.extra['retryCount'] ?? 0;
  final currentAttempt = err.requestOptions.extra['currentAttempt'] ?? 0;

  // ── Log the failure (analytics / Sentry placeholder) ────────────
  ApiHelperUtil.handleErrorLogging(
    err,
    retryCount: retryCount,
    currentAttempt: currentAttempt,
  );

  // ── Retry on retryable errors ───────────────────────────────────
  if (_isRetryableError(err) && currentAttempt < retryCount) {
    networkLog.warning(
      'Request failed. Attempt ${currentAttempt + 1} of $retryCount — '
      '${err.requestOptions.uri}',
    );

    final delay = Duration(milliseconds: _calculateBackoff(currentAttempt));
    await Future<void>.delayed(delay);

    try {
      final requestOptions = err.requestOptions;
      requestOptions.extra['currentAttempt'] = currentAttempt + 1;

      // Use a clean Dio for the retry (avoids re-entering interceptors).
      final retryDio = Dio(BaseOptions(
        connectTimeout: dio.options.connectTimeout,
        sendTimeout: dio.options.sendTimeout,
        receiveTimeout: dio.options.receiveTimeout,
      ));

      // Attach Talker logging to the retry Dio as well.
      retryDio.interceptors.add(
        TalkerDioLogger(
          talker: networkLog,
          settings: const TalkerDioLoggerSettings(
            printResponseData: true,
            printRequestData: true,
            printErrorData: true,
            printResponseMessage: true,
            printErrorMessage: true,
          ),
        ),
      );

      final response = await retryDio.fetch<dynamic>(requestOptions);
      return handler.resolve(response);
    } catch (retryError) {
      DioException updatedErr;

      if (retryError is DioException) {
        updatedErr = retryError;
        updatedErr.requestOptions.extra['currentAttempt'] =
            currentAttempt + 1;
        updatedErr.requestOptions.extra['retryCount'] = retryCount;
      } else {
        updatedErr = DioException(
          requestOptions: err.requestOptions.copyWith(
            extra: {
              ...err.requestOptions.extra,
              'currentAttempt': currentAttempt + 1,
              'retryCount': retryCount,
            },
          ),
          error: retryError,
          type: DioExceptionType.unknown,
          message: retryError.toString(),
        );
      }

      return _handleErrorWithRetry(
        err: updatedErr,
        handler: handler,
        dio: dio,
        ref: ref,
      );
    }
  }

  // ── Parse error type from response body ─────────────────────────
  // (Following miracle-app pattern — ready for 401 / token-refresh.)
  if (err.response != null) {
    var errorType = '';
    try {
      final errorResp = err.response?.data;
      if (errorResp is Map) {
        errorType = errorResp['type']?.toString() ?? '';
        if (errorType.isEmpty) {
          errorType = (errorResp['error'] ?? '').toString();
        }
      }
    } catch (_) {
      errorType = '';
    }

    // TODO: Handle 401 token refresh here when auth is integrated.
    //
    // if (err.response?.statusCode == 401) {
    //   try {
    //     final updatedProfile = await ref.read(userProfileProvider.notifier).refreshToken();
    //     final requestOptions = err.requestOptions;
    //     requestOptions.headers['Authorization'] = 'Bearer ${updatedProfile.accessToken}';
    //     final tokenRefreshDio = Dio(dio.options);
    //     final response = await tokenRefreshDio.fetch<dynamic>(requestOptions);
    //     return handler.resolve(response);
    //   } catch (e) {
    //     networkLog.error('Failed to refresh token: $e');
    //   }
    // }

    // errorType is parsed and ready for 401/token-refresh logic above.
    // ignore: unused_local_variable
    final parsedErrorType = errorType;
  }

  return handler.next(err);
}

// ── Retry extension on Dio ──────────────────────────────────────────

extension RetryOptions on Dio {
  Options _addRetryOptions(Options? options, int retryCount) {
    final requestOptions = options ?? Options();
    requestOptions.extra = {
      ...requestOptions.extra ?? {},
      'retryCount': retryCount,
      'currentAttempt': 0,
    };
    return requestOptions;
  }

  /// GET with automatic retry on transient failures.
  Future<Response<T>> getWithRetry<T>(
    String path, {
    int retryCount = 2,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) {
    return get<T>(
      path,
      queryParameters: queryParameters,
      options: _addRetryOptions(options, retryCount),
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
  }

  /// POST with automatic retry on transient failures.
  Future<Response<T>> postWithRetry<T>(
    String path, {
    dynamic data,
    int retryCount = 2,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) {
    return post<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: _addRetryOptions(options, retryCount),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
  }

  /// PUT with automatic retry on transient failures.
  Future<Response<T>> putWithRetry<T>(
    String path, {
    dynamic data,
    int retryCount = 2,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) {
    return put<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: _addRetryOptions(options, retryCount),
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
  }

  /// DELETE with automatic retry on transient failures.
  Future<Response<T>> deleteWithRetry<T>(
    String path, {
    dynamic data,
    int retryCount = 2,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return delete<T>(
      path,
      data: data,
      queryParameters: queryParameters,
      options: _addRetryOptions(options, retryCount),
      cancelToken: cancelToken,
    );
  }
}
