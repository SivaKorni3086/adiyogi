import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:adiyogi/common/results/api_results.dart';
import 'package:adiyogi/wallpapers/api/wallpaper_api.dart';

part 'wallpaper_provider.g.dart';

// ── Dummy data (remove when API is ready) ───────────────────────────
const _dummyWallpaperUrls = [
  'https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0?w=800&q=80',
  'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800&q=80',
  'https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?w=800&q=80',
  'https://images.unsplash.com/photo-1465146344425-f00d5f5c8f07?w=800&q=80',
  'https://images.unsplash.com/photo-1518173946687-a9e5dab0d46d?w=800&q=80',
];

// ── Wallpaper list provider ─────────────────────────────────────────
@Riverpod(keepAlive: true)
class WallpaperList extends _$WallpaperList {
  @override
  Future<List<String>> build() async {
    return _fetchWallpapers();
  }

  Future<List<String>> _fetchWallpapers() async {
    final api = ref.read(wallpaperApiProvider);
    final result = await api.fetchWallpapers();

    switch (result) {
      case Success(:final value):
        return value;
      case Failure():
        // Fallback to dummy data while API is not ready.
        return _dummyWallpaperUrls;
    }
  }

  /// Force-refresh the wallpaper list from the server.
  Future<void> refresh() async {
    state = const AsyncLoading();
    state = AsyncData(await _fetchWallpapers());
  }
}

// ── Download state ──────────────────────────────────────────────────
@riverpod
class WallpaperDownload extends _$WallpaperDownload {
  CancelToken? _cancelToken;

  @override
  WallpaperDownloadState build() {
    ref.onDispose(() => _cancelToken?.cancel());
    return const WallpaperDownloadState.idle();
  }

  /// Downloads the wallpaper at [url].
  ///
  /// Updates state with progress, then success/failure.
  Future<void> download(String url) async {
    _cancelToken?.cancel();
    _cancelToken = CancelToken();

    state = const WallpaperDownloadState.downloading(progress: 0);

    final api = ref.read(wallpaperApiProvider);
    final result = await api.downloadWallpaper(
      url: url,
      cancelToken: _cancelToken,
      onProgress: (progress) {
        state = WallpaperDownloadState.downloading(progress: progress);
      },
    );

    switch (result) {
      case Success(:final value):
        state = WallpaperDownloadState.success(filePath: value);
      case Failure(:final exception):
        if (exception.errorType == 'cancelled') {
          state = const WallpaperDownloadState.idle();
        } else {
          state = WallpaperDownloadState.error(message: exception.message);
        }
    }
  }

  /// Cancel an in-progress download.
  void cancel() {
    _cancelToken?.cancel();
    state = const WallpaperDownloadState.idle();
  }

  /// Reset back to idle (e.g. after showing a success snackbar).
  void reset() {
    state = const WallpaperDownloadState.idle();
  }
}

// ── Download state model ────────────────────────────────────────────
sealed class WallpaperDownloadState {
  const WallpaperDownloadState();

  const factory WallpaperDownloadState.idle() = WallpaperDownloadIdle;
  const factory WallpaperDownloadState.downloading({
    required double progress,
  }) = WallpaperDownloading;
  const factory WallpaperDownloadState.success({
    required String filePath,
  }) = WallpaperDownloadSuccess;
  const factory WallpaperDownloadState.error({
    required String message,
  }) = WallpaperDownloadError;

  bool get isDownloading => this is WallpaperDownloading;
  double get progress => switch (this) {
        WallpaperDownloading(:final progress) => progress,
        _ => 0,
      };
}

class WallpaperDownloadIdle extends WallpaperDownloadState {
  const WallpaperDownloadIdle();
}

class WallpaperDownloading extends WallpaperDownloadState {
  @override
  final double progress;
  const WallpaperDownloading({required this.progress});
}

class WallpaperDownloadSuccess extends WallpaperDownloadState {
  final String filePath;
  const WallpaperDownloadSuccess({required this.filePath});
}

class WallpaperDownloadError extends WallpaperDownloadState {
  final String message;
  const WallpaperDownloadError({required this.message});
}
