import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ServerCogIcon extends DrawIconBase {
  const ServerCogIcon({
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
      ..moveTo(10.852, 14.772)
      ..lineTo(10.469, 15.695),
    Path()
      ..moveTo(13.148, 14.772)
      ..arcToPoint(const Offset(10.852, 9.228),
          radius: const Radius.circular(3), largeArc: true, clockwise: false)
      ..lineTo(10.469, 8.305),
    Path()
      ..moveTo(13.148, 9.228)
      ..lineTo(13.531, 8.305),
    Path()
      ..moveTo(13.53, 15.696)
      ..lineTo(13.148, 14.772)
      ..arcToPoint(const Offset(10.852, 9.228),
          radius: const Radius.circular(3), largeArc: true),
    Path()
      ..moveTo(14.772, 10.852)
      ..lineTo(15.695, 10.469),
    Path()
      ..moveTo(14.772, 13.148)
      ..lineTo(15.695, 13.531),
    Path()
      ..moveTo(4.5, 10)
      ..lineTo(4, 10)
      ..arcToPoint(const Offset(2, 8), radius: const Radius.circular(2))
      ..lineTo(2, 4)
      ..arcToPoint(const Offset(4, 2), radius: const Radius.circular(2))
      ..lineTo(20, 2)
      ..arcToPoint(const Offset(22, 4), radius: const Radius.circular(2))
      ..lineTo(22, 8)
      ..arcToPoint(const Offset(20, 10), radius: const Radius.circular(2))
      ..lineTo(19.5, 10),
    Path()
      ..moveTo(4.5, 14)
      ..lineTo(4, 14)
      ..arcToPoint(const Offset(2, 16),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 20)
      ..arcToPoint(const Offset(4, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 22)
      ..arcToPoint(const Offset(22, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 16)
      ..arcToPoint(const Offset(20, 14),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19.5, 14),
    Path()
      ..moveTo(6, 18)
      ..lineTo(6.01, 18),
    Path()
      ..moveTo(6, 6)
      ..lineTo(6.01, 6),
    Path()
      ..moveTo(9.228, 10.852)
      ..lineTo(8.305, 10.469),
    Path()
      ..moveTo(9.228, 13.148)
      ..lineTo(8.305, 13.531),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Gear turns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(1.3 * pulse);
    canvas.translate(-12.0, -12.0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[10], paint);
    canvas.drawPath(_paths[11], paint);
    canvas.restore();
  }
}
