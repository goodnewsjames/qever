import 'package:flutter/material.dart';
import 'package:fleather/fleather.dart';

class EditorTheme {
  EditorTheme._();

  static const String fontFamily = 'Inter';

  static const Color textColor = Color(0xFF252525);
  static const Color secondaryTextColor = Color(0xFF858585);
  static const Color linkColor = Color(0xFF3975D7);
  static const Color dividerColor = Color(0xFFE0E0E0);

  static FleatherThemeData light() {
    const baseStyle = TextStyle(
      fontFamily: fontFamily,
      fontSize: 18,
      height: 1.5,
      color: textColor,
      fontWeight: FontWeight.w400
    );

    TextBlockTheme blockStyle({
      TextStyle style = baseStyle,
      double top = 0,
      double bottom = 2,
      double lineTop = 2,
      double lineBottom = 2,
      
    }) {
      return TextBlockTheme(
        style: style,
        spacing: VerticalSpacing(top: top, bottom: bottom),
        lineSpacing: VerticalSpacing(
          top: lineTop,
          bottom: lineBottom,
        ),
      );
    }

    return FleatherThemeData(
      // Inline styles
      bold: const TextStyle(fontWeight: FontWeight.bold),
      italic: const TextStyle(fontStyle: FontStyle.italic),
      underline: const TextStyle(
        decoration: TextDecoration.underline,
      ),
      strikethrough: const TextStyle(
        decoration: TextDecoration.lineThrough,
        decorationThickness: 1.6,
        fontWeight: FontWeight.w400
      ),
      link: const TextStyle(
        color: linkColor,
        decoration: TextDecoration.underline,

      ),

      // Normal paragraph
      paragraph: blockStyle(),

      // Headings
      heading1: blockStyle(
        style: baseStyle.copyWith(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          height: 1.2,
        ),
        top: 8,
        bottom: 6,
      ),
      heading2: blockStyle(
        style: baseStyle.copyWith(
          fontSize: 25,
          fontWeight: FontWeight.bold,
          height: 1.2,
        ),
        top: 6,
        bottom: 4,
      ),
      heading3: blockStyle(
        style: baseStyle.copyWith(
          fontSize: 21,
          fontWeight: FontWeight.w600,
          height: 1.25,
        ),
        top: 4,
        bottom: 4,
      ),
      heading4: blockStyle(
        style: baseStyle.copyWith(
          fontSize: 19,
          fontWeight: FontWeight.w600,
        ),
      ),
      heading5: blockStyle(
        style: baseStyle.copyWith(
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
      heading6: blockStyle(
        style: baseStyle.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),

      // Lists, including checklists
      lists: blockStyle(
        top: 4,
        bottom: 4,
        lineTop: 4,
        lineBottom: 4,

        
      ),

      // Quote
      quote: blockStyle(
        style: baseStyle.copyWith(
          color: secondaryTextColor,
          fontStyle: FontStyle.italic,
        ),
        top: 4,
        bottom: 4,
      ),

      // Code block
      code: blockStyle(
        style: const TextStyle(
          fontFamily: 'monospace',
          fontSize: 14,
          height: 1.4,
          color: textColor,
        ),
        top: 4,
        bottom: 4,
      ),

      // Inline code
      inlineCode: InlineCodeThemeData(
        style: const TextStyle(
          fontFamily: 'monospace',
          fontSize: 14,
          color: textColor,
        ),
        backgroundColor: const Color(0xFFF0F0F0),
      ),

      // Horizontal rule
      horizontalRule:  HorizontalRuleThemeData(
        height: 20,
        thickness: 1,
        color: dividerColor,
      ),
    );
  }
}
