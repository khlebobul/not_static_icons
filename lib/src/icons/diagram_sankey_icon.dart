import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class DiagramSankeyIcon extends DrawIconBase {
  const DiagramSankeyIcon({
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
      ..moveTo(21, 12)
      ..cubicTo(18.466, 12, 16.942, 11.508, 15.907, 10.92)
      ..cubicTo(14.842, 10.314, 14.084, 9.495, 13.171, 8.4)
      ..cubicTo(12.321, 7.38, 11.201, 5.928, 9.614, 4.843)
      ..cubicTo(7.914, 3.68, 5.814, 3, 3, 3)
      ..arcToPoint(const Offset(2, 4),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(2, 7)
      ..arcToPoint(const Offset(3, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..cubicTo(4.935, 8, 6.023, 8.444, 6.792, 8.97)
      ..cubicTo(7.673, 9.572, 8.304, 10.37, 9.329, 11.6)
      ..cubicTo(10.029, 12.44, 10.877, 13.427, 12.02, 14.318),
    Path()
      ..moveTo(3, 16)
      ..arcToPoint(const Offset(2, 17),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(2, 20)
      ..arcToPoint(const Offset(3, 21),
          radius: const Radius.circular(1), clockwise: false)
      ..cubicTo(13, 21, 13, 17, 21, 17)
      ..arcToPoint(const Offset(22, 16),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(22, 13)
      ..arcToPoint(const Offset(21, 12),
          radius: const Radius.circular(1), clockwise: false)
      ..cubicTo(13, 12, 13, 16, 3, 16),
    Path()
      ..moveTo(3, 3)
      ..lineTo(21, 3)
      ..arcToPoint(const Offset(22, 4), radius: const Radius.circular(1))
      ..lineTo(22, 7)
      ..arcToPoint(const Offset(21, 8), radius: const Radius.circular(1))
      ..lineTo(12.964, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Flow paths pulse from their center';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 - pulse * 0.07;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
