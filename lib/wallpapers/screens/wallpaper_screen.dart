import 'package:adiyogi/common/assets/common_asset.dart';
import 'package:adiyogi/common/extensions/build_context_extensions.dart';
import 'package:adiyogi/common/widgets/app_text/app_text.dart';
import 'package:adiyogi/common/widgets/common_buttons.dart';
import 'package:adiyogi/translations_generated/translations.g.dart';
import 'package:adiyogi/wallpapers/providers/wallpaper_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class WallpaperScreen extends HookConsumerWidget {
  const WallpaperScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wallpaperListAsync = ref.watch(wallpaperListProvider);
    final downloadState = ref.watch(wallpaperDownloadProvider);
    final downloadNotifier = ref.read(wallpaperDownloadProvider.notifier);

    final pageController = usePageController(viewportFraction: 0.7);
    final currentPage = useState(0.0);

    // Listen to page scroll for smooth carousel animation.
    useEffect(() {
      void listener() => currentPage.value = pageController.page ?? 0;
      pageController.addListener(listener);
      return () => pageController.removeListener(listener);
    }, [pageController]);

    // Show snackbar on download success / error.
    ref.listen(wallpaperDownloadProvider, (prev, next) {
      switch (next) {
        case WallpaperDownloadSuccess(:final filePath):
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Wallpaper saved to $filePath'),
              behavior: SnackBarBehavior.floating,
            ),
          );
          downloadNotifier.reset();
        case WallpaperDownloadError(:final message):
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(message),
              behavior: SnackBarBehavior.floating,
            ),
          );
          downloadNotifier.reset();
        default:
          break;
      }
    });

    final frameWidth = context.screenWidth * 0.75;
    final frameHeight = context.screenHeight * 0.6;

    const frameInset = EdgeInsets.only(
      left: 14,
      right: 14,
      top: 14,
      bottom: 14,
    );

    return RepaintBoundary(
        child: Scaffold(
            backgroundColor: Color(0xFF000225),
            body: Stack(
              children: [
                Positioned.fill(
                    child: Image.asset(
                  CommonAsset.icwallBackground,
                  fit: BoxFit.cover,
                )),
                SafeArea(
                  top: true,
                  bottom: false,
                  child: Container(
                    child: wallpaperListAsync.when(
                      loading: () => const Center(child: CircularProgressIndicator()),
                      error: (err, _) => Center(child: Text('Error: $err')),
                      data: (wallpapers) => Column(
                        spacing: 16,
                        children: [
                          ShaderMask(
                            shaderCallback: (rect) {
                              return LinearGradient(
                                //background: linear-gradient(180deg, #FFFCE6 0%, #FFED7B 100%);
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                stops: [0.0, 1.0],
                                colors: [Color(0xFFFFFCE6), Color(0xFFFFED7B)],
                              ).createShader(rect);
                            },
                            child: SText(t.wallpaperTab.shivaWallpapers,
                                style:
                                    TextStyle(fontSize: 32, fontWeight: FontWeight.w600)),
                          ),
                          // ── Carousel area ─────────────────────────────────
                          Expanded(
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // ── Scrollable wallpaper cards ───────────────
                                SizedBox(
                                  width: context.screenWidth,
                                  height: frameHeight - 16,
                                  child: PageView.builder(
                                    controller: pageController,
                                    itemCount: wallpapers.length,
                                    itemBuilder: (context, index) {
                                      return AnimatedBuilder(
                                        animation: pageController,
                                        builder: (context, child) {
                                          double diff = (currentPage.value - index)
                                              .clamp(-1.0, 1.0);
                                          double absDiff = diff.abs();
                                          double scale = 1.0 - (absDiff * 0.20);
                                          double translateY = absDiff * 30;

                                          return Transform(
                                            alignment: Alignment.center,
                                            transform: Matrix4.identity()
                                              ..scale(scale)
                                              ..translate(0.0, translateY),
                                            child: child,
                                          );
                                        },
                                        child: _WallpaperCard(url: wallpapers[index]),
                                      );
                                    },
                                  ),
                                ),
                                // ── Static phone frame overlay ──────────────
                                IgnorePointer(
                                  child: SizedBox(
                                    width: frameWidth,
                                    height: frameHeight,
                                    child: Padding(
                                      padding: frameInset,
                                      child: Image.asset(
                                        CommonAsset.icAndroidFrame,
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // ── Download button ───────────────────────────────
                          SafeArea(
                            top: false,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 24,
                                right: 24,
                                bottom: 8,
                              ),
                              child: AppButton(
                                onPressed: () {
                                  if (downloadState.isDownloading) return;
                                  final idx = currentPage.value.round();
                                  downloadNotifier.download(wallpapers[idx]);
                                },
                                text: t.wallpaperTab.download,
                                isLoading: downloadState.isDownloading,
                                buttonVariant: AppButtonVariant.brand,
                                buttonSize: AppButtonSize.big,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            )));
  }
}

// ── Wallpaper card widget ───────────────────────────────────────────
class _WallpaperCard extends StatelessWidget {
  const _WallpaperCard({required this.url});
  final String url;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: CachedNetworkImage(
          imageUrl: url,
          fit: BoxFit.cover,
          placeholder: (_, __) => Container(
            color: Colors.black12,
            child: const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
          errorWidget: (_, __, ___) => Container(
            color: Colors.black26,
            child: const Icon(
              Icons.broken_image_rounded,
              color: Colors.white54,
              size: 48,
            ),
          ),
        ),
      ),
    );
  }
}
