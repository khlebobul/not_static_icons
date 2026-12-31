import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RadarIcon extends DrawIconBase {
  const RadarIcon({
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
      ..moveTo(19.07, 4.93)
      ..arcToPoint(const Offset(6.99, 3.34),
          radius: const Radius.circular(10), clockwise: false),
    Path()
      ..moveTo(4, 6)
      ..lineTo(4.01, 6),
    Path()
      ..moveTo(2.29, 9.62)
      ..arcToPoint(const Offset(21.31, 8.35),
          radius: const Radius.circular(10), largeArc: true, clockwise: false),
    Path()
      ..moveTo(16.24, 7.76)
      ..arcToPoint(const Offset(8.23, 16.67),
          radius: const Radius.circular(6), largeArc: true, clockwise: false),
    Path()
      ..moveTo(12, 18)
      ..lineTo(12.01, 18),
    Path()
      ..moveTo(17.99, 11.66)
      ..arcToPoint(const Offset(15.77, 16.67),
          radius: const Radius.circular(6)),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 2)),
    Path()
      ..moveTo(13.41, 10.59)
      ..lineTo(19.07, 4.93),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Radar beam sweeps clockwise';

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
    canvas.translate(12, 12);
    canvas.rotate(3.14 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[7], paint);
    canvas.restore();
  }
}
