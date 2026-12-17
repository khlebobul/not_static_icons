import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HdmiPortIcon extends DrawIconBase {
  const HdmiPortIcon({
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
      ..moveTo(22, 9)
      ..arcToPoint(const Offset(21, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(3, 8)
      ..arcToPoint(const Offset(2, 9),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(2, 13)
      ..arcToPoint(const Offset(3, 14),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(3.5, 14)
      ..arcToPoint(const Offset(5.1, 14.8), radius: const Radius.circular(2))
      ..lineTo(5.4, 15.2)
      ..arcToPoint(const Offset(7, 16),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17, 16)
      ..arcToPoint(const Offset(18.6, 15.2),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18.9, 14.8)
      ..arcToPoint(const Offset(20.5, 14), radius: const Radius.circular(2))
      ..lineTo(21, 14)
      ..arcToPoint(const Offset(22, 13),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(8, 12)
      ..lineTo(16, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Connector pin retracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - .65 * pulse, 1);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
