import 'dart:math' as math;

import 'package:flutter/material.dart';

class TopRightChamferBorder extends ShapeBorder {
  final double chamferSize;
  final BorderSide side;

  const TopRightChamferBorder({
    this.chamferSize = 20,
    this.side = BorderSide.none,
  });

  static double _valid(double value) {
    return value.isFinite && value > 0 ? value : 0.0;
  }

  double get _width => side.style == BorderStyle.none
      ? 0.0
      : _valid(side.width);

  double get _chamfer => _valid(chamferSize);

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

  Path _createPath(Rect rect, {required double chamfer}) {
    final path = Path();

    if (!_isValidRect(rect)) return path;

    final c = math.min(
      chamfer,
      math.min(rect.width, rect.height),
    );

    final left = rect.left;
    final top = rect.top;
    final right = rect.right;
    final bottom = rect.bottom;

    path.moveTo(left, top);
    path.lineTo(right - c, top);

    if (c > 0) {
      path.lineTo(right, top + c);
    } else {
      path.lineTo(right, top);
    }

    path.lineTo(right, bottom);
    path.lineTo(left, bottom);
    path.close();

    return path;
  }

  @override
  Path getOuterPath(
    Rect rect, {
    TextDirection? textDirection,
  }) {
    return _createPath(rect, chamfer: _chamfer);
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
      chamfer: math.max(0.0, _chamfer - inset),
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
      chamfer: math.max(0.0, _chamfer - inset),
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

    return TopRightChamferBorder(
      chamferSize: _chamfer * factor,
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
