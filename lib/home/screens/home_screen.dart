import 'package:adiyogi/common/assets/common_asset.dart';
import 'package:adiyogi/common/extensions/build_context_extensions.dart';
import 'package:adiyogi/common/widgets/svg_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:video_player/video_player.dart';

/// Dummy video URL — replace with real stream later.
const _dummyVideoUrl =
    'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4';

class HomeScreen extends HookConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = useMemoized(
      () => VideoPlayerController.networkUrl(Uri.parse(_dummyVideoUrl)),
    );
    final isInitialized = useState(false);

    useEffect(() {
      controller.initialize().then((_) {
        controller.setLooping(true);
        controller.play();
        isInitialized.value = true;
      });
      return controller.dispose;
    }, [controller]);

    return Container(
      color: context.bgColorTheme.surfaceBase,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // ── Full-screen looping video ──────────────────────────
          if (isInitialized.value)
            SizedBox.expand(
              child: FittedBox(
                fit: BoxFit.cover,
                child: SizedBox(
                  width: controller.value.size.width,
                  height: controller.value.size.height,
                  child: VideoPlayer(controller),
                ),
              ),
            )
          else
            const Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            ),

          // ── Action buttons (right side, vertical) ─────────────
          Positioned(
            right: 16,
            bottom: context.devicePaddingBottom + 100,
            child: const _ActionButtonColumn(),
          ),
        ],
      ),
    );
  }
}

// ── Vertical column of circular action buttons ──────────────────────
class _ActionButtonColumn extends StatelessWidget {
  const _ActionButtonColumn();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 16,
      children: [
        _CircularActionButton(
          icon: CommonAsset.icFlame,
          label: 'Diya',
          badgeIcon: Icons.add,
          onTap: () {
            // TODO: Diya / Lamp action
          },
        ),
        _CircularActionButton(
          icon: CommonAsset.icOm,
          label: 'Om',
          badgeIcon: Icons.close,
          onTap: () {
            // TODO: Om / Chanting action
          },
        ),
        _CircularActionButton(
          icon: CommonAsset.icrudraksha,
          label: 'Rudraksha',
          onTap: () {
            // TODO: Rudraksha action
          },
        ),
        _CircularActionButton(
          icon: CommonAsset.icWhatsapp,
          label: 'WhatsApp',
          backgroundColor: const Color(0xFF25D366),
          onTap: () {
            // TODO: WhatsApp share action
          },
        ),
      ],
    );
  }
}

// ── Single circular button with optional badge ──────────────────────
class _CircularActionButton extends StatelessWidget {
  const _CircularActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.badgeIcon,
    this.backgroundColor,
  });

  final String icon;
  final String label;
  final VoidCallback onTap;
  final IconData? badgeIcon;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    const double size = 64;

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Main circle
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: SSvgAssetPicture(
                CommonAsset.icButtonBg,
                useOriginalColor: true,
              ),
            ),
            Positioned(top: 0, left: 0, right: 0, child: Image.asset(icon)),
            // Optional badge (top-right)
          ],
        ),
      ),
    );
  }
}
