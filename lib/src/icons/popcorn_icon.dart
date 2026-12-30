import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PopcornIcon extends DrawIconBase {
  const PopcornIcon({
    super.key,
    super.size,
    super.color,
    super.hoverColor,
    super.animationDuration,
    super.strokeWidth,
    super.reverseOnExit,
    super.enableTouchInteraction,
    super.infiniteLoop,
    super.onTap,
    super.interactive,
    super.controller,
  });

  static final _paths = <Path>[
    Path()
      ..moveTo(18, 8)
      ..arcToPoint(const Offset(18, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(14, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(10, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(6, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(6, 8),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(10, 22)
      ..lineTo(9, 8),
    Path()
      ..moveTo(14, 22)
      ..lineTo(15, 8),
    Path()
      ..moveTo(20, 8)
      ..cubicTo(20.5, 8, 20.9, 8.4, 20.8, 9)
      ..lineTo(18.2, 21)
      ..cubicTo(18.1, 21.5, 17.5, 22, 17, 22)
      ..lineTo(7, 22)
      ..cubicTo(6.4, 22, 5.9, 21.6, 5.8, 21)
      ..lineTo(3.2, 9)
      ..cubicTo(3.1, 8.4, 3.5, 8, 4, 8)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Kernels pop up';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -0.5 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
