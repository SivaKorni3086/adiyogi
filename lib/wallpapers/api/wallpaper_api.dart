import 'dart:io';

import 'package:dio/dio.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import 'package:adiyogi/common/providers/api_client_provider.dart';
import 'package:adiyogi/common/results/api_results.dart';

class WallpaperApi {
  final Dio client;

  WallpaperApi(this.client);

  // ── Fetch wallpaper list ────────────────────────────────────────
  /// Fetches a list of wallpaper image URLs from the server.
  ///
  /// Returns [Success] with a list of URLs, or [Failure] on error.
  Future<EitherResponse<List<String>>> fetchWallpapers() async {
    try {
      // TODO: Replace with actual endpoint when API is ready
      final response = await client.getWithRetry<Map<String, dynamic>>(
        '<BASE_URL>/wallpapers',
        retryCount: 2,
      );

      if (response.statusCode == 200) {
        final data = response.data?['data'] as List<dynamic>;
        final urls = data.map((e) => e['url'] as String).toList();
        return Success(urls);
      }

      return Failure(ApiException(
        'Failed to fetch wallpapers: ${response.statusMessage}',
      ));
    } on DioException catch (e) {
      return Failure(ApiException(
        e.message ?? 'Network error while fetching wallpapers',
        e.type.name,
      ));
    } catch (e) {
      return Failure(ApiException('Unexpected error: $e'));
    }
  }

  // ── Download wallpaper ──────────────────────────────────────────
  /// Downloads a wallpaper from [url] and saves it into
  /// `DCIM/Adiyogi/` so it shows up in the device gallery.
  ///
  /// On iOS the image is saved to the app's documents directory
  /// (iOS doesn't expose DCIM directly).
  ///
  /// Returns [Success] with the local file path, or [Failure] on error.
  /// An optional [onProgress] callback receives progress as 0.0 → 1.0.
  Future<EitherResponse<String>> downloadWallpaper({
    required String url,
    String? fileName,
    void Function(double progress)? onProgress,
    CancelToken? cancelToken,
  }) async {
    try {
      final directory = await _getWallpaperDirectory();
      final resolvedFileName = fileName ??
          'adiyogi_wallpaper_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final filePath = '${directory.path}/$resolvedFileName';

      await client.download(
        url,
        filePath,
        cancelToken: cancelToken,
        onReceiveProgress: (received, total) {
          if (total > 0 && onProgress != null) {
            onProgress(received / total);
          }
        },
      );

      // Verify the file was written
      final file = File(filePath);
      if (await file.exists()) {
        return Success(filePath);
      }

      return Failure(ApiException('File was not saved correctly'));
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) {
        return Failure(ApiException('Download cancelled', 'cancelled'));
      }
      return Failure(ApiException(
        e.message ?? 'Network error while downloading wallpaper',
        e.type.name,
      ));
    } catch (e) {
      return Failure(ApiException('Unexpected error: $e'));
    }
  }

  /// Returns `DCIM/Adiyogi/` on Android, app documents on iOS.
  /// Creates the folder if it doesn't exist yet.
  Future<Directory> _getWallpaperDirectory() async {
    if (Platform.isAndroid) {
      // Android external storage → DCIM/Adiyogi
      final dcim = Directory('/storage/emulated/0/Download/Adiyogi');
      if (!await dcim.exists()) {
        await dcim.create(recursive: true);
      }
      return dcim;
    }

    // iOS / fallback → app documents
    return getApplicationDocumentsDirectory();
  }

  // ── Delete cached wallpaper ─────────────────────────────────────
  /// Removes a previously downloaded wallpaper at [filePath].
  Future<bool> deleteCachedWallpaper(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
        return true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }
}

// ── Provider ────────────────────────────────────────────────────────
final wallpaperApiProvider = Provider<WallpaperApi>(
  (ref) => WallpaperApi(ref.read(apiClientProvider)),
);
