import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class DoghouseIcon extends DrawIconBase {
  const DoghouseIcon({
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
      ..moveTo(2, 9.718)
      ..lineTo(10.82, 3.385)
      ..arcToPoint(const Offset(13.18, 3.385), radius: const Radius.circular(2))
      ..lineTo(22, 9.718),
    Path()
      ..moveTo(20, 8.282)
      ..lineTo(18.993, 19.184)
      ..arcToPoint(const Offset(17, 21), radius: const Radius.circular(2))
      ..lineTo(7, 21)
      ..arcToPoint(const Offset(5.008, 19.184),
          radius: const Radius.circular(2))
      ..lineTo(4, 8.282),
    Path()
      ..moveTo(8.5, 9.938)
      ..arcToPoint(const Offset(15.5, 9.938), radius: const Radius.circular(7)),
    Path()
      ..moveTo(9, 21)
      ..lineTo(9, 16)
      ..arcToPoint(const Offset(15, 16), radius: const Radius.circular(3))
      ..lineTo(15, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Roof lifts slightly';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, pulse * -0.85);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
