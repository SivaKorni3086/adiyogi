import 'package:dio/dio.dart';

/// Contains helper functions for API client error handling and logging.
///
/// Modelled after miracle-app's `ApiHelperUtil`. As the app grows,
/// add domain checks, Sentry logging, path trimming, etc. here.
abstract class ApiHelperUtil {
  // ── Error logging ─────────────────────────────────────────────────

  /// Logs API errors to your error-monitoring service.
  ///
  /// Currently a no-op placeholder. Wire up Sentry / Crashlytics when
  /// those services are integrated.
  static void handleErrorLogging(
    DioException error, {
    required int retryCount,
    required int currentAttempt,
  }) {
    // TODO: Add Sentry / Crashlytics integration.
    //
    // Filter out noise:
    //   - Skip offline connection errors
    //   - Skip expected 404s on specific endpoints
    //
    // Attach context:
    //   - http_request (url, method, headers, data)
    //   - http_response (status_code, headers, data)
    //   - retry_info (retryCount, currentAttempt)
  }

  // ── Domain checks ─────────────────────────────────────────────────
  // Add domain validation helpers here when multi-domain support is needed.
  //
  // Example:
  // static bool isAdiyogiDomain(String baseDomain) {
  //   return adiyogiDomainsList.contains(baseDomain);
  // }

  // ── Path sanitisation ─────────────────────────────────────────────

  /// Trims user-specific IDs from endpoint paths so errors can be
  /// grouped properly in Sentry / Crashlytics.
  ///
  /// e.g. `/api/users/abc123-def456` → `/api/users`
  static String trimUserSpecificIds(String endpointPath) {
    if (endpointPath.isEmpty) return endpointPath;

    final segments =
        endpointPath.split('/').where((s) => s.isNotEmpty).toList();
    if (segments.isEmpty) return endpointPath;

    final lastSegment = segments.last.trim();

    if (_isLikelyId(lastSegment)) {
      segments.removeLast();
      return '/${segments.join('/')}';
    }

    return endpointPath;
  }

  /// Heuristic: checks if [value] looks like a UUID, hex ID, XID, etc.
  static bool _isLikelyId(String value) {
    // UUID: xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx
    if (value.length == 36 && _uuidRegex.hasMatch(value)) return true;
    // Hex-only ID (32+ chars, e.g. SSO ID)
    if (value.length >= 32 && _hexRegex.hasMatch(value)) return true;
    // Short UUID / XID (20-22 chars, alphanumeric)
    if (value.length >= 20 &&
        value.length <= 22 &&
        _alphanumRegex.hasMatch(value)) return true;

    return false;
  }

  static final _uuidRegex = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
  );
  static final _hexRegex = RegExp(r'^[0-9a-fA-F]+$');
  static final _alphanumRegex = RegExp(r'^[0-9a-zA-Z]+$');
}
