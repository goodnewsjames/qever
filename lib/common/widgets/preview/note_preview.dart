import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fleather/fleather.dart';

class NotePreview extends StatelessWidget {
  const NotePreview({
    super.key,
    required this.content,
    this.maxLines = 8,
    this.textColor = Colors.black87,
    this.lineHeight = 1.2,
  });

  final String content;
  final int maxLines;
  final Color textColor;
  final double lineHeight;

  @override
  Widget build(BuildContext context) {
    try {
      final decoded = jsonDecode(content);

      if (decoded is! List) {
        return _fallback();
      }

      // Decode the saved Fleather document.
      final document = ParchmentDocument.fromJson(decoded);

      // Get Fleather's normalized document Delta.
      final delta = document.toDelta().toJson();

      final lines = _parseLines(delta);

      return Text.rich(
        TextSpan(children: _buildLines(lines)),
        softWrap: true,
        maxLines: maxLines < 1 ? 1 : maxLines,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: textColor,
          height: lineHeight,
        ),
      );
    } catch (error, stackTrace) {
      debugPrint('NotePreview error: $error');
      debugPrintStack(stackTrace: stackTrace);
      return _fallback();
    }
  }

  Widget _fallback() {
    return Text(
      content,
      softWrap: true,
      maxLines: maxLines < 1 ? 1 : maxLines,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: textColor,
        height: lineHeight,
      ),
    );
  }

  // Convert the Delta operations into individual document lines.
  List<_PreviewLine> _parseLines(List delta) {
    final lines = <_PreviewLine>[];
    final spans = <InlineSpan>[];

    for (final operation in delta) {
      if (operation is! Map) continue;

      final insert = operation['insert'];

      // Ignore embeds for this text-only preview.
      if (insert is! String) continue;

      final rawAttributes = operation['attributes'];

      final attributes = rawAttributes is Map
          ? Map<String, dynamic>.from(rawAttributes)
          : <String, dynamic>{};

      var start = 0;

      // An operation can contain more than one newline.
      // Process every newline instead of assuming one per operation.
      for (var i = 0; i < insert.length; i++) {
        if (insert[i] != '\n') continue;

        final text = insert.substring(start, i);

        if (text.isNotEmpty) {
          spans.add(
            TextSpan(
              text: text,
              style: _inlineStyle(attributes),
            ),
          );
        }

        // Line attributes are stored on the newline.
        lines.add(
          _PreviewLine(
            spans: List<InlineSpan>.of(spans),
            attributes: Map<String, dynamic>.from(
              attributes,
            ),
          ),
        );

        spans.clear();
        start = i + 1;
      }

      // Keep any text after the last newline.
      final remaining = insert.substring(start);

      if (remaining.isNotEmpty) {
        spans.add(
          TextSpan(
            text: remaining,
            style: _inlineStyle(attributes),
          ),
        );
      }
    }

    // Add the last line if the document doesn't end with a newline.
    if (spans.isNotEmpty || lines.isEmpty) {
      lines.add(
        _PreviewLine(
          spans: List<InlineSpan>.of(spans),
          attributes: const {},
        ),
      );
    }

    return lines;
  }

  // Fleather inline attributes.
  TextStyle _inlineStyle(Map<String, dynamic> attributes) {
    final foreground = attributes['fg'];
    final background = attributes['bg'];

    final decorations = <TextDecoration>[];

    if (attributes['u'] == true ||
        attributes['a'] is String) {
      decorations.add(TextDecoration.underline);
    }

    if (attributes['s'] == true) {
      decorations.add(TextDecoration.lineThrough);
    }

    return TextStyle(
      fontWeight: attributes['b'] == true
          ? FontWeight.bold
          : null,
      fontStyle: attributes['i'] == true
          ? FontStyle.italic
          : null,
      fontFamily: attributes['c'] == true
          ? 'monospace'
          : null,
      color: foreground is int ? Color(foreground) : null,
      backgroundColor: background is int
          ? Color(background)
          : null,
      decoration: decorations.isEmpty
          ? null
          : TextDecoration.combine(decorations),
    );
  }

  // Render list markers and checklist states.
  List<InlineSpan> _buildLines(List<_PreviewLine> lines) {
    final result = <InlineSpan>[];

    var number = 0;
    String? previousBlock;
    int? previousIndent;

    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      final attributes = line.attributes;

      final block = attributes['block'];

      final checked = attributes['checked'] == true;

      final indentValue = attributes['indent'];
      final indent = indentValue is num
          ? indentValue.toInt().clamp(0, 10)
          : 0;

      // Reset numbering when the ordered-list sequence changes.
      if (block != 'ol' ||
          previousBlock != 'ol' ||
          previousIndent != indent) {
        number = 0;
      }

      String marker = '';

      switch (block) {
        case 'ul':
          marker = '• ';
          break;

        case 'ol':
          number++;
          marker = '$number. ';
          break;

        case 'cl':
          marker = checked ? '☑ ' : '☐ ';
          break;
      }

      previousBlock = block is String ? block : null;
      previousIndent = indent;

      final isChecked = block == 'cl' && checked;

      result.add(
        TextSpan(
          children: [
            if (indent > 0) TextSpan(text: '  ' * indent),

            if (marker.isNotEmpty) TextSpan(text: marker),

            TextSpan(
              style: isChecked
                  ? TextStyle(
                      color: textColor.withValues(alpha: 0.55),
                      decoration:
                          TextDecoration.lineThrough,
                    )
                  : null,
              children: line.spans,
            ),
          ],
        ),
      );

      // Separate individual document lines.
      if (i < lines.length - 1) {
        result.add(const TextSpan(text: '\n'));
      }
    }

    return result;
  }
}

class _PreviewLine {
  const _PreviewLine({
    required this.spans,
    required this.attributes,
  });

  final List<InlineSpan> spans;
  final Map<String, dynamic> attributes;
}
