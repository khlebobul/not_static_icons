import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HourglassCogIcon extends DrawIconBase {
  const HourglassCogIcon({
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
      ..moveTo(14.305, 19.53)
      ..lineTo(15.228, 19.148),
    Path()
      ..moveTo(15.228, 16.852)
      ..lineTo(14.305, 16.469),
    Path()
      ..moveTo(16.852, 15.228)
      ..lineTo(16.469, 14.305),
    Path()
      ..moveTo(16.852, 20.772)
      ..lineTo(16.469, 21.696),
    Path()
      ..moveTo(17, 2)
      ..lineTo(17, 6.172)
      ..arcToPoint(const Offset(16.414, 7.586),
          radius: const Radius.circular(2))
      ..lineTo(7.586, 16.414)
      ..arcToPoint(const Offset(7, 17.828),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(7, 22),
    Path()
      ..moveTo(19.148, 15.228)
      ..lineTo(19.531, 14.305),
    Path()
      ..moveTo(19.53, 21.696)
      ..lineTo(19.148, 20.772),
    Path()
      ..moveTo(20.772, 16.852)
      ..lineTo(21.696, 16.469),
    Path()
      ..moveTo(20.772, 19.148)
      ..lineTo(21.696, 19.531),
    Path()
      ..moveTo(5, 22)
      ..lineTo(11.159, 22),
    Path()
      ..moveTo(5, 2)
      ..lineTo(19, 2),
    Path()
      ..moveTo(7, 2)
      ..lineTo(7, 6.172)
      ..arcToPoint(const Offset(7.586, 7.586),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12.774, 12.774),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 18), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Gear spins around its hub';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.drawPath(_paths[10], paint);
    canvas.drawPath(_paths[11], paint);
    canvas.save();
    canvas.translate(18, 18);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-18, -18);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[12], paint);
    canvas.restore();
  }
}
