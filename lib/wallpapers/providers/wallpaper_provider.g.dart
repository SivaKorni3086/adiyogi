// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wallpaper_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$wallpaperListHash() => r'0b7312f875c2c0a6d257ea439293b82f04e7dccf';

/// See also [WallpaperList].
@ProviderFor(WallpaperList)
final wallpaperListProvider =
    AsyncNotifierProvider<WallpaperList, List<String>>.internal(
  WallpaperList.new,
  name: r'wallpaperListProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$wallpaperListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$WallpaperList = AsyncNotifier<List<String>>;
String _$wallpaperDownloadHash() => r'f7d7a45af098b0097528103db2cf467ffcbde43a';

/// See also [WallpaperDownload].
@ProviderFor(WallpaperDownload)
final wallpaperDownloadProvider = AutoDisposeNotifierProvider<WallpaperDownload,
    WallpaperDownloadState>.internal(
  WallpaperDownload.new,
  name: r'wallpaperDownloadProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$wallpaperDownloadHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$WallpaperDownload = AutoDisposeNotifier<WallpaperDownloadState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
