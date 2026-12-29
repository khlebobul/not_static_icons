import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MopedIcon extends DrawIconBase {
  const MopedIcon({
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
      ..moveTo(18.16, 14.12)
      ..lineTo(15.233, 5.673)
      ..arcToPoint(const Offset(14.288, 5),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(13, 5),
    Path()
      ..moveTo(19, 10)
      ..arcToPoint(const Offset(12.072, 16),
          radius: const Radius.circular(7), clockwise: false),
    Path()
      ..moveTo(2, 10)
      ..lineTo(7.5, 10)
      ..arcToPoint(const Offset(10.247, 11.795),
          radius: const Radius.circular(3))
      ..lineTo(11.916, 15.598)
      ..arcToPoint(const Offset(11.01, 17), radius: const Radius.circular(1))
      ..lineTo(8, 17),
    Path()..addOval(Rect.fromCircle(center: const Offset(19, 17), radius: 3)),
    Path()..addOval(Rect.fromCircle(center: const Offset(5, 17), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Suspension dips over the wheels';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(0, 1.4 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
