import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class EngineIcon extends DrawIconBase {
  const EngineIcon({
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
      ..moveTo(10, 3)
      ..lineTo(16, 3),
    Path()
      ..moveTo(13, 3)
      ..lineTo(13, 7),
    Path()
      ..moveTo(2, 10)
      ..lineTo(2, 16),
    Path()
      ..moveTo(2, 13)
      ..lineTo(6, 13),
    Path()
      ..moveTo(6, 16)
      ..arcToPoint(const Offset(8, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(9, 18)
      ..arcToPoint(const Offset(10.6, 18.8), radius: const Radius.circular(2))
      ..lineTo(10.9, 19.2)
      ..arcToPoint(const Offset(12.5, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(14.764, 20)
      ..arcToPoint(const Offset(16.553, 18.894),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18.223, 15.553)
      ..arcToPoint(const Offset(19.118, 15), radius: const Radius.circular(1))
      ..lineTo(21, 15)
      ..arcToPoint(const Offset(22, 14),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(22, 10)
      ..arcToPoint(const Offset(21, 9),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(17.5, 9)
      ..arcToPoint(const Offset(16.7, 8.6), radius: const Radius.circular(1))
      ..lineTo(15.8, 7.4)
      ..arcToPoint(const Offset(15, 7),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11, 7)
      ..arcToPoint(const Offset(10.2, 7.4),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9.3, 8.6)
      ..arcToPoint(const Offset(8.5, 9), radius: const Radius.circular(1))
      ..lineTo(7, 9)
      ..arcToPoint(const Offset(6, 10),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Engine vibrates';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(wave * 0.5, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
