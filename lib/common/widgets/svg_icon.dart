import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SSvgAssetPicture extends StatelessWidget {
  final String assetPath;
  final double? height;
  final Color color;
  final bool useOriginalColor;

  const SSvgAssetPicture(
    this.assetPath, {
    super.key,
    this.color = Colors.white,
    this.useOriginalColor = false,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      assetPath,
      colorFilter: useOriginalColor ? null : ColorFilter.mode(color, BlendMode.srcIn),
      height: height,
    );
  }
}
