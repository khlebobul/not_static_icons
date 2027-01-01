import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShipCargoIcon extends DrawIconBase {
  const ShipCargoIcon({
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
      ..moveTo(12, 15)
      ..lineTo(12, 12),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 4),
    Path()
      ..moveTo(16.5, 12)
      ..lineTo(16.5, 9)
      ..arcToPoint(const Offset(17.5, 8), radius: const Radius.circular(1))
      ..lineTo(18.5, 8)
      ..arcToPoint(const Offset(19.5, 7),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(19.5, 5)
      ..arcToPoint(const Offset(18.5, 4),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(5.5, 4)
      ..arcToPoint(const Offset(4.5, 5),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(4.5, 7)
      ..arcToPoint(const Offset(5.5, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6.5, 8)
      ..arcToPoint(const Offset(7.5, 9), radius: const Radius.circular(1))
      ..lineTo(7.5, 12),
    Path()
      ..moveTo(19.38, 19)
      ..cubicTo(20.456, 17.185, 21.016, 14.11, 21.008, 12.992)
      ..arcToPoint(const Offset(20.008, 12),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(3.984, 12)
      ..arcToPoint(const Offset(2.984, 12.984),
          radius: const Radius.circular(1), clockwise: false)
      ..cubicTo(2.954, 14.844, 3.954, 18.605, 5.81, 20.76),
    Path()
      ..moveTo(2, 20)
      ..cubicTo(2.6, 20.5, 3.2, 21, 4.5, 21)
      ..cubicTo(7, 21, 7, 19, 9.5, 19)
      ..cubicTo(10.8, 19, 11.4, 19.5, 12, 20)
      ..cubicTo(12.6, 20.5, 13.2, 21, 14.5, 21)
      ..cubicTo(17, 21, 17, 19, 19.5, 19)
      ..cubicTo(20.8, 19, 21.4, 19.5, 22, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Ship bobs';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(0, 0.5 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
