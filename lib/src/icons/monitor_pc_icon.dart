import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MonitorPcIcon extends DrawIconBase {
  const MonitorPcIcon({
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
      ..moveTo(10, 15)
      ..lineTo(4, 15)
      ..arcToPoint(const Offset(2, 13), radius: const Radius.circular(2))
      ..lineTo(2, 7)
      ..arcToPoint(const Offset(4, 5), radius: const Radius.circular(2))
      ..lineTo(10, 5),
    Path()
      ..moveTo(10, 19)
      ..lineTo(5, 19),
    Path()
      ..moveTo(14, 11)
      ..lineTo(22, 11),
    Path()
      ..moveTo(14, 7)
      ..lineTo(22, 7),
    Path()
      ..moveTo(18, 17)
      ..lineTo(18.01, 17),
    Path()
      ..moveTo(9, 19)
      ..lineTo(9, 15),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(14, 3, 8, 18), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Power indicator lights up';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(18, 17);
    canvas.scale(1 + 1.45 * pulse);
    canvas.translate(-18, -17);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
