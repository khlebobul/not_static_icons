import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ReceiptEuroIcon extends DrawIconBase {
  const ReceiptEuroIcon({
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
      ..moveTo(15.828, 14.829)
      ..arcToPoint(const Offset(10.172, 14.829),
          radius: const Radius.circular(4))
      ..arcToPoint(const Offset(10.172, 9.172),
          radius: const Radius.circular(4))
      ..arcToPoint(const Offset(15.828, 9.172),
          radius: const Radius.circular(4)),
    Path()
      ..moveTo(4, 3)
      ..arcToPoint(const Offset(5, 2), radius: const Radius.circular(1))
      ..arcToPoint(const Offset(5.7, 2.2), radius: const Radius.circular(1.3))
      ..lineTo(6.633, 2.8)
      ..arcToPoint(const Offset(8.033, 2.8),
          radius: const Radius.circular(1.3), clockwise: false)
      ..lineTo(8.967, 2.2)
      ..arcToPoint(const Offset(10.367, 2.2),
          radius: const Radius.circular(1.3))
      ..lineTo(11.3, 2.8)
      ..arcToPoint(const Offset(12.7, 2.8),
          radius: const Radius.circular(1.3), clockwise: false)
      ..lineTo(13.633, 2.2)
      ..arcToPoint(const Offset(15.033, 2.2),
          radius: const Radius.circular(1.3))
      ..lineTo(15.967, 2.8)
      ..arcToPoint(const Offset(17.367, 2.8),
          radius: const Radius.circular(1.3), clockwise: false)
      ..lineTo(18.3, 2.2)
      ..arcToPoint(const Offset(19, 2), radius: const Radius.circular(1.3))
      ..arcToPoint(const Offset(20, 3), radius: const Radius.circular(1))
      ..lineTo(20, 21)
      ..arcToPoint(const Offset(19, 22), radius: const Radius.circular(1))
      ..arcToPoint(const Offset(18.3, 21.8), radius: const Radius.circular(1.3))
      ..lineTo(17.367, 21.2)
      ..arcToPoint(const Offset(15.967, 21.2),
          radius: const Radius.circular(1.3), clockwise: false)
      ..lineTo(15.033, 21.8)
      ..arcToPoint(const Offset(13.633, 21.8),
          radius: const Radius.circular(1.3))
      ..lineTo(12.7, 21.2)
      ..arcToPoint(const Offset(11.3, 21.2),
          radius: const Radius.circular(1.3), clockwise: false)
      ..lineTo(10.367, 21.8)
      ..arcToPoint(const Offset(8.967, 21.8),
          radius: const Radius.circular(1.3))
      ..lineTo(8.033, 21.2)
      ..arcToPoint(const Offset(6.633, 21.2),
          radius: const Radius.circular(1.3), clockwise: false)
      ..lineTo(5.7, 21.8)
      ..arcToPoint(const Offset(5, 22), radius: const Radius.circular(1.3))
      ..arcToPoint(const Offset(4, 21), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(8, 12)
      ..lineTo(13, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Currency symbol pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 + 0.18 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
