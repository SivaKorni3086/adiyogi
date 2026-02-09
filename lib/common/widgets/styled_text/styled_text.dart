import 'package:flutter/material.dart';
import 'package:adiyogi/common/widgets/app_text/app_text.dart';

/// Usage Example :
/// Sadhguru has told to [[(sectionId) wake up early]]. There are [[ (bold) {{numberOfReasons}} reasons ]] for this. Username is {{varValue}}
///
/* StyledText(
    text:
        'Sadhguru has told to [[(sectionId) wake up early]]. There are [[ (bold) {{numberOfReasons}} reasons ]] for this. Username is {{varValue}}',
    style: TextStyle(color: Colors.white, fontSize: 18),
    substitutions: {'numberOfReasons': 10, 'varValue': 'name'},
    styleMap: {
      'sectionId': TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.red,
          fontSize: 22),
      'bold': TextStyle(fontWeight: FontWeight.bold)
    },
    gradientMap: {
      'sectionId': GradientConfig(
        colors: [Colors.blue, Colors.red],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
  );
*/

class GradientConfig {
  final List<Color> colors;
  final AlignmentGeometry begin;
  final AlignmentGeometry end;
  final BlendMode blendMode;
  final List<double>? stops;

  const GradientConfig({
    required this.colors,
    this.begin = Alignment.topLeft,
    this.end = Alignment.bottomRight,
    this.blendMode = BlendMode.srcIn,
    this.stops,
  });
}

class StyledText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Map<String, TextStyle> styleMap;
  final Map<String, dynamic> substitutions;
  final Map<String, GradientConfig> gradientMap;
  final TextAlign textAlign;
  final int maxLines;

  const StyledText({
    super.key,
    required this.text,
    this.styleMap = const {},
    this.substitutions = const {},
    this.gradientMap = const {},
    this.textAlign = TextAlign.start,
    required this.style,
    this.maxLines = 4,
  });

  String _processSubstitutions(String text) {
    return text.replaceAllMapped(RegExp(r'\{\{(.*?)\}\}'), (match) {
      String key = match.group(1)!.trim();
      return substitutions[key]?.toString() ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    String processedText = _processSubstitutions(text);

    List<InlineSpan> spans = [];
    int currentIndex = 0;

    RegExp pattern = RegExp(r'\[\[\s*\((.*?)\)\s*(.*?)\s*\]\]');

    Iterable<RegExpMatch> matches = pattern.allMatches(processedText);

    for (RegExpMatch match in matches) {
      // Add text before the match
      if (match.start > currentIndex) {
        spans.add(TextSpan(
          text: processedText.substring(currentIndex, match.start),
          style: style,
        ));
      }

      String identifier = match.group(1)!.trim();
      String content = match.group(2)!.trim();

      // Check if this identifier has a gradient config
      if (gradientMap.containsKey(identifier)) {
        GradientConfig gradientConfig = gradientMap[identifier]!;
        TextStyle? appliedStyle = styleMap[identifier] ?? style;

        // Use WidgetSpan to embed ShaderMask
        spans.add(WidgetSpan(
          child: ShaderMask(
            blendMode: gradientConfig.blendMode,
            shaderCallback: (Rect bounds) {
              return LinearGradient(
                colors: gradientConfig.colors,
                begin: gradientConfig.begin,
                end: gradientConfig.end,
                stops: gradientConfig.stops,
              ).createShader(bounds);
            },
            child: SText(
              content,
              style: appliedStyle.copyWith(
                color: Colors.white, // Required for gradient to show
              ),
            ),
          ),
        ));
      } else {
        // No gradient, use normal TextSpan
        TextStyle? appliedStyle = styleMap[identifier] ?? style;
        spans.add(TextSpan(
          text: content,
          style: appliedStyle,
        ));
      }

      currentIndex = match.end;
    }

    // Add any remaining text after the last match
    if (currentIndex < processedText.length) {
      spans.add(TextSpan(
        text: processedText.substring(currentIndex),
        style: style,
      ));
    }

    return Text.rich(
      TextSpan(
        style: style,
        children: spans,
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      softWrap: true,
      overflow: TextOverflow.clip,
      textWidthBasis: TextWidthBasis.longestLine,
    );
  }
}