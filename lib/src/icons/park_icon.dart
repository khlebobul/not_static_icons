import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ParkIcon extends DrawIconBase {
  const ParkIcon({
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
      ..moveTo(12, 18)
      ..lineTo(22, 18),
    Path()
      ..moveTo(13.248, 9.998)
      ..arcToPoint(const Offset(11.75, 8.6),
          radius: const Radius.circular(4.5), clockwise: false)
      ..lineTo(11.75, 8)
      ..arcToPoint(const Offset(4.25, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(6.5, 17),
          radius: const Radius.circular(4.9), clockwise: false)
      ..lineTo(8, 17),
    Path()
      ..moveTo(15, 14)
      ..lineTo(13, 20),
    Path()
      ..moveTo(19, 14)
      ..lineTo(21, 20),
    Path()
      ..moveTo(21, 14)
      ..lineTo(13, 14),
    Path()
      ..moveTo(8, 20)
      ..lineTo(8, 14.078)
      ..arcToPoint(const Offset(7.414, 12.664),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6.5, 11.75),
    Path()
      ..moveTo(9.205, 12.795)
      ..lineTo(8, 14),
    Path()..addOval(Rect.fromCircle(center: const Offset(19, 6), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Sun dips toward the bench';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(0, 1.6 * pulse);
    canvas.drawPath(_paths[7], paint);
    canvas.restore();
  }
}
