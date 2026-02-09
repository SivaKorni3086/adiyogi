import 'package:adiyogi/common/assets/common_asset.dart';
import 'package:adiyogi/common/themes/color_themes/app_colors.dart';
import 'package:adiyogi/translations_generated/translations.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

/// A custom bottom navigation bar with a gradient background.
///
/// - No selection indicator / highlight on tap.
/// - Selected icon tinted via `iconColorTheme.navSelected`.
/// - Background gradient via `bgColorTheme.navGradient*`.
///
/// All colours are pulled from [AppColorTheme] so nothing is hardcoded.
class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    required this.currentIndex,
    required this.onTap,
    super.key,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<AppColorTheme>()!;
    final selectedColor = colors.iconColorTheme.navSelected;
    final unselectedColor = colors.iconColorTheme.navUnselected;

    final items = [
      _NavItem(asset: CommonAsset.darshan, label: t.bottomNavBar.darshan),
      _NavItem(asset: CommonAsset.wallpaper, label: t.bottomNavBar.wallpaper),
      _NavItem(asset: CommonAsset.songs, label: t.bottomNavBar.songs),
    ];

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: const [0.0001, 0.3077, 1.0],
          colors: [
            Colors.transparent,
            colors.bgColorTheme.navGradientMid,
            colors.bgColorTheme.navGradientEnd,
          ],
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final isSelected = index == currentIndex;
              final item = items[index];
              final color = isSelected ? selectedColor : unselectedColor;

              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onTap(index),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        item.asset,
                        colorFilter: ColorFilter.mode(
                          color,
                          BlendMode.srcIn,
                        ),
                        width: 24,
                        height: 24,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  const _NavItem({required this.asset, required this.label});
  final String asset;
  final String label;
}
