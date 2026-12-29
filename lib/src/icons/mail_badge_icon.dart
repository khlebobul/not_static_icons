import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MailBadgeIcon extends DrawIconBase {
  const MailBadgeIcon({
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
      ..moveTo(22, 7.7)
      ..lineTo(22, 6)
      ..arcToPoint(const Offset(20, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(2, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 18)
      ..arcToPoint(const Offset(4, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12.25, 20),
    Path()
      ..moveTo(12, 12.996)
      ..arcToPoint(const Offset(10.97, 12.7),
          radius: const Radius.circular(1.94))
      ..lineTo(2, 7),
    Path()
      ..moveTo(20.69, 16.479)
      ..lineTo(21.98, 21.359)
      ..arcToPoint(const Offset(21.282, 21.95),
          radius: const Radius.circular(0.5))
      ..lineTo(19.439, 21.101)
      ..arcToPoint(const Offset(18.56, 21.102),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16.714, 21.952)
      ..arcToPoint(const Offset(16.022, 21.359),
          radius: const Radius.circular(0.5))
      ..lineTo(17.312, 16.479),
    Path()..addOval(Rect.fromCircle(center: const Offset(19, 14), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Seal lifts off the envelope';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, -1.5 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
