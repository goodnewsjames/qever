import 'dart:math' as math;

import 'package:flutter/material.dart';

class BottomRightSquircleBorder extends ShapeBorder {
  final double squircleRadius;
  final BorderSide side;

  const BottomRightSquircleBorder({
    this.squircleRadius = 30,
    this.side = BorderSide.none,
  });

  static const double _control = 0.909056;

  static double _valid(double value) {
    return value.isFinite && value > 0 ? value : 0.0;
  }

  double get _width => side.style == BorderStyle.none
      ? 0.0
      : _valid(side.width);

  double get _radius => _valid(squircleRadius);

  double get _alignment {
    if (!side.strokeAlign.isFinite) return 0.0;
    return side.strokeAlign.clamp(-1.0, 1.0).toDouble();
  }

  double get _innerInset =>
      _width * (1.0 - _alignment) / 2.0;

  double get _centerlineInset => _width * -_alignment / 2.0;

  @override
  EdgeInsetsGeometry get dimensions =>
      EdgeInsets.all(_innerInset);

  Path _createPath(Rect rect, {required double radius}) {
    final path = Path();

    if (!_isValidRect(rect)) return path;

    final r = math.min(
      radius,
      math.min(rect.width, rect.height),
    );

    final left = rect.left;
    final top = rect.top;
    final right = rect.right;
    final bottom = rect.bottom;

    path.moveTo(left, top);
    path.lineTo(right, top);
    path.lineTo(right, bottom - r);

    if (r > 0) {
      final k = _control;

      path.cubicTo(
        right,
        bottom - r * (1.0 - k),
        right - r * (1.0 - k),
        bottom,
        right - r,
        bottom,
      );
    }

    path.lineTo(left, bottom);
    path.close();

    return path;
  }

  @override
  Path getOuterPath(
    Rect rect, {
    TextDirection? textDirection,
  }) {
    return _createPath(rect, radius: _radius);
  }

  @override
  Path getInnerPath(
    Rect rect, {
    TextDirection? textDirection,
  }) {
    final inset = _innerInset;

    if (inset == 0) {
      return getOuterPath(
        rect,
        textDirection: textDirection,
      );
    }

    final innerRect = rect.deflate(inset);

    if (!_isValidRect(innerRect)) return Path();

    return _createPath(
      innerRect,
      radius: math.max(0.0, _radius - inset),
    );
  }

  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    TextDirection? textDirection,
  }) {
    if (_width <= 0) return;

    final inset = _centerlineInset;
    final strokeRect = rect.deflate(inset);

    if (!_isValidRect(strokeRect)) return;

    final path = _createPath(
      strokeRect,
      radius: math.max(0.0, _radius - inset),
    );

    final paint = side.toPaint()
      ..isAntiAlias = true
      ..style = PaintingStyle.stroke
      ..strokeWidth = _width
      ..strokeJoin = StrokeJoin.miter;

    canvas.drawPath(path, paint);
  }

  @override
  ShapeBorder scale(double t) {
    final factor = _valid(t);

    return BottomRightSquircleBorder(
      squircleRadius: _radius * factor,
      side: side.scale(factor),
    );
  }
}

bool _isValidRect(Rect rect) {
  return rect.left.isFinite &&
      rect.top.isFinite &&
      rect.right.isFinite &&
      rect.bottom.isFinite &&
      rect.width > 0 &&
      rect.height > 0;
}
