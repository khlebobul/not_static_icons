import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class DatabaseCogIcon extends DrawIconBase {
  const DatabaseCogIcon({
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
      ..moveTo(21, 10.5)
      ..lineTo(21, 5),
    Path()
      ..moveTo(3, 12)
      ..arcToPoint(const Offset(10.599, 14.963),
          radius: const Radius.elliptical(9, 3), clockwise: false),
    Path()
      ..moveTo(3, 5)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(11.148, 21.987),
          radius: const Radius.elliptical(9, 3), clockwise: false),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 18), radius: 3)),
    Path()
      ..addOval(
          Rect.fromCenter(center: const Offset(12, 5), width: 18, height: 6)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cog turns beside the database';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.drawPath(_paths[10], paint);
    canvas.drawPath(_paths[12], paint);
    canvas.save();
    canvas.translate(18, 18);
    canvas.rotate(pulse * 0.75);
    canvas.translate(-18, -18);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[11], paint);
    canvas.restore();
  }
}
