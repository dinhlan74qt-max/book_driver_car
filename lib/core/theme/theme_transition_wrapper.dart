import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:book_drive_car/core/theme/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

/// Reveals the new theme from the selected option over a frame of the old theme.
class ThemeTransitionWrapper extends StatefulWidget {
  final Widget child;

  const ThemeTransitionWrapper({super.key, required this.child});

  @override
  State<ThemeTransitionWrapper> createState() => _ThemeTransitionWrapperState();
}

class _ThemeTransitionWrapperState extends State<ThemeTransitionWrapper>
    with SingleTickerProviderStateMixin {
  final _contentKey = GlobalKey();
  late final AnimationController _controller;
  _ThemeRevealPainter? _painter;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
    )..addStatusListener(_onAnimationStatus);
    themeController.transitionTrigger.addListener(_startReveal);
  }

  void _startReveal() {
    final boundary = _contentKey.currentContext?.findRenderObject();
    if (MediaQuery.disableAnimationsOf(context) ||
        boundary is! RenderRepaintBoundary ||
        !boundary.hasSize ||
        boundary.size.isEmpty) {
      _clearReveal();
      return;
    }

    final ui.Image image;
    try {
      // The controller signals before the new theme rebuilds the app.
      image = boundary.toImageSync(
        pixelRatio: math.min(MediaQuery.devicePixelRatioOf(context), 2.0),
      );
    } catch (_) {
      // The theme can still change when there is no frame to capture.
      _clearReveal();
      return;
    }

    final globalOrigin = themeController.lastTransitionOrigin;
    final origin = globalOrigin == null
        ? boundary.size.center(Offset.zero)
        : boundary.globalToLocal(globalOrigin);

    _painter?.image.dispose();
    setState(() {
      _painter = _ThemeRevealPainter(
        animation: _controller,
        image: image,
        origin: origin,
        frameSize: boundary.size,
      );
    });
    _controller.forward(from: 0);
  }

  void _onAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) _clearReveal();
  }

  void _clearReveal() {
    final painter = _painter;
    if (painter == null) return;
    _controller.stop();
    setState(() => _painter = null);
    painter.image.dispose();
  }

  @override
  void dispose() {
    themeController.transitionTrigger.removeListener(_startReveal);
    _controller.dispose();
    _painter?.image.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(key: _contentKey, child: widget.child),
        if (_painter case final painter?)
          IgnorePointer(
            child: RepaintBoundary(
              child: CustomPaint(painter: painter, willChange: true),
            ),
          ),
      ],
    );
  }
}

class _ThemeRevealPainter extends CustomPainter {
  final Animation<double> animation;
  final ui.Image image;
  final Offset origin;
  final Size frameSize;
  final Paint _imagePaint = Paint()..filterQuality = FilterQuality.low;
  final Rect _sourceRect;
  final double _maxRadius;

  _ThemeRevealPainter({
    required this.animation,
    required this.image,
    required this.origin,
    required this.frameSize,
  }) : _sourceRect = Rect.fromLTWH(
         0,
         0,
         image.width.toDouble(),
         image.height.toDouble(),
       ),
       _maxRadius = Offset(
         math.max(origin.dx, frameSize.width - origin.dx),
         math.max(origin.dy, frameSize.height - origin.dy),
       ).distance,
       super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    if (size != frameSize || animation.isCompleted) return;

    final bounds = Offset.zero & size;
    final radius = Curves.easeOutCubic.transform(animation.value) * _maxRadius;
    canvas.save();
    if (radius > 0) {
      final outside = Path()
        ..fillType = PathFillType.evenOdd
        ..addRect(bounds)
        ..addOval(Rect.fromCircle(center: origin, radius: radius));
      canvas.clipPath(outside);
    }
    canvas.drawImageRect(image, _sourceRect, bounds, _imagePaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ThemeRevealPainter oldDelegate) => true;
}
