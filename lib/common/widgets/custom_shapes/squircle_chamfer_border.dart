import 'dart:math' as math;

import 'package:flutter/material.dart';

class SquircleChamferBorder extends ShapeBorder {
  final double chamferSize;
  final double squircleRadius;
  final BorderSide side;

  const SquircleChamferBorder({
    this.chamferSize = 20,
    this.squircleRadius = 30,
    this.side = BorderSide.none,
  });

  // Cubic approximation of a superellipse corner.
  static const double _control = 0.909056;

  static double _valid(double value) {
    return value.isFinite && value > 0 ? value : 0.0;
  }

  double get _width {
    return side.style == BorderStyle.none
        ? 0.0
        : _valid(side.width);
  }

  double get _chamfer => _valid(chamferSize);

  double get _radius => _valid(squircleRadius);

  double get _alignment {
    if (!side.strokeAlign.isFinite) return 0.0;
    return side.strokeAlign.clamp(-1.0, 1.0).toDouble();
  }

  // Inset required for the inner boundary.
  double get _innerInset {
    return _width * (1.0 - _alignment) / 2.0;
  }

  // Positive = inward, negative = outward.
  double get _centerlineInset {
    return _width * -_alignment / 2.0;
  }

  @override
  EdgeInsetsGeometry get dimensions {
    return EdgeInsets.all(_innerInset);
  }

  Path _createPath(
    Rect rect, {
    required double chamfer,
    required double radius,
  }) {
    final path = Path();

    if (!rect.left.isFinite ||
        !rect.top.isFinite ||
        !rect.right.isFinite ||
        !rect.bottom.isFinite ||
        rect.width <= 0 ||
        rect.height <= 0) {
      return path;
    }

    final width = rect.width;
    final height = rect.height;

    // Constrain both corners to the available dimensions.
    final c = math.min(chamfer, math.min(width, height));

    final r = math.min(
      radius,
      math.min(width, math.max(0.0, height - c)),
    );

    final left = rect.left;
    final top = rect.top;
    final right = rect.right;
    final bottom = rect.bottom;

    // Top-left.
    path.moveTo(left, top);

    // Top edge.
    path.lineTo(right - c, top);

    // Top-right 45-degree chamfer.
    if (c > 0) {
      path.lineTo(right, top + c);
    } else {
      path.lineTo(right, top);
    }

    // Right edge.
    path.lineTo(right, bottom - r);

    // Bottom-right continuous-style squircle.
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

    // Bottom and left edges.
    path.lineTo(left, bottom);
    path.close();

    return path;
  }

  @override
  Path getOuterPath(
    Rect rect, {
    TextDirection? textDirection,
  }) {
    return _createPath(
      rect,
      chamfer: _chamfer,
      radius: _radius,
    );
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

    if (innerRect.width <= 0 || innerRect.height <= 0) {
      return Path();
    }

    return _createPath(
      innerRect,
      chamfer: math.max(0.0, _chamfer - inset),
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

    if (!strokeRect.left.isFinite ||
        !strokeRect.top.isFinite ||
        !strokeRect.right.isFinite ||
        !strokeRect.bottom.isFinite ||
        strokeRect.width <= 0 ||
        strokeRect.height <= 0) {
      return;
    }

    final path = _createPath(
      strokeRect,
      chamfer: math.max(0.0, _chamfer - inset),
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

    return SquircleChamferBorder(
      chamferSize: _chamfer * factor,
      squircleRadius: _radius * factor,
      side: side.scale(factor),
    );
  }
}
