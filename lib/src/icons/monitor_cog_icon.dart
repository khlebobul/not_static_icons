import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MonitorCogIcon extends DrawIconBase {
  const MonitorCogIcon({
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
      ..moveTo(12, 17)
      ..lineTo(12, 21),
    Path()
      ..moveTo(14.305, 7.53)
      ..lineTo(15.228, 7.148),
    Path()
      ..moveTo(15.228, 4.852)
      ..lineTo(14.305, 4.469),
    Path()
      ..moveTo(16.852, 3.228)
      ..lineTo(16.469, 2.304),
    Path()
      ..moveTo(16.852, 8.772)
      ..lineTo(16.469, 9.695),
    Path()
      ..moveTo(19.148, 3.228)
      ..lineTo(19.531, 2.304),
    Path()
      ..moveTo(19.53, 9.696)
      ..lineTo(19.148, 8.772),
    Path()
      ..moveTo(20.772, 4.852)
      ..lineTo(21.696, 4.469),
    Path()
      ..moveTo(20.772, 7.148)
      ..lineTo(21.696, 7.531),
    Path()
      ..moveTo(22, 13)
      ..lineTo(22, 15)
      ..arcToPoint(const Offset(20, 17), radius: const Radius.circular(2))
      ..lineTo(4, 17)
      ..arcToPoint(const Offset(2, 15), radius: const Radius.circular(2))
      ..lineTo(2, 5)
      ..arcToPoint(const Offset(4, 3), radius: const Radius.circular(2))
      ..lineTo(11, 3),
    Path()
      ..moveTo(8, 21)
      ..lineTo(16, 21),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 6), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Gear turns beside the display';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.drawPath(_paths[10], paint);
    canvas.drawPath(_paths[11], paint);
    canvas.save();
    canvas.translate(18, 6);
    canvas.rotate(1.2 * pulse);
    canvas.translate(-18, -6);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.restore();
  }
}
