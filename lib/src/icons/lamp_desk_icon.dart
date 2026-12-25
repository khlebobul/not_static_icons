import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LampDeskIcon extends DrawIconBase {
  const LampDeskIcon({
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
      ..moveTo(10.293, 2.293)
      ..arcToPoint(const Offset(11.707, 2.293),
          radius: const Radius.circular(1))
      ..lineTo(14.207, 4.793)
      ..lineTo(20.201, 6.02)
      ..arcToPoint(const Offset(20.707, 7.707),
          radius: const Radius.circular(1))
      ..lineTo(13.707, 14.707)
      ..arcToPoint(const Offset(12.02, 14.201),
          radius: const Radius.circular(1))
      ..lineTo(10.793, 8.207)
      ..lineTo(8.293, 5.707)
      ..arcToPoint(const Offset(8.293, 4.293), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(14.207, 4.793)
      ..lineTo(10.793, 8.207),
    Path()
      ..moveTo(3, 20)
      ..arcToPoint(const Offset(5, 18), radius: const Radius.circular(2))
      ..lineTo(9, 18)
      ..arcToPoint(const Offset(11, 20), radius: const Radius.circular(2))
      ..lineTo(11, 21)
      ..arcToPoint(const Offset(10, 22), radius: const Radius.circular(1))
      ..lineTo(4, 22)
      ..arcToPoint(const Offset(3, 21), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(9.086, 6.5)
      ..lineTo(4.293, 11.293)
      ..arcToPoint(const Offset(4.113, 12.463),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(7, 18),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lampshade swings from side to side';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(9.086, 6.5);
    canvas.rotate(0.12 * wave);
    canvas.translate(-9.086, -6.5);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
