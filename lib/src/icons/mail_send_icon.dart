import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MailSendIcon extends DrawIconBase {
  const MailSendIcon({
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
      ..moveTo(21.317, 14.035)
      ..arcToPoint(const Offset(21.966, 14.682),
          radius: const Radius.circular(0.5))
      ..lineTo(19.216, 21.682)
      ..arcToPoint(const Offset(18.288, 21.692),
          radius: const Radius.circular(0.5))
      ..lineTo(17.276, 19.264)
      ..arcToPoint(const Offset(16.736, 18.724),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(14.309, 17.716)
      ..arcToPoint(const Offset(14.317, 16.789),
          radius: const Radius.circular(0.5))
      ..close(),
    Path()
      ..moveTo(22, 10)
      ..lineTo(22, 6)
      ..arcToPoint(const Offset(20, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(2, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 18)
      ..arcToPoint(const Offset(4, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(10.93, 20),
    Path()
      ..moveTo(22, 7)
      ..lineTo(13.03, 12.7)
      ..arcToPoint(const Offset(10.97, 12.7), radius: const Radius.circular(2))
      ..lineTo(2, 7),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Paper plane launches upward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -2.2 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
