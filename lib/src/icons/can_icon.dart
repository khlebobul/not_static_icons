import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CanIcon extends DrawIconBase {
  const CanIcon({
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
      ..moveTo(21, 10.5)
      ..arcToPoint(const Offset(3, 10.5),
          radius: const Radius.elliptical(9, 2.5))
      ..lineTo(3, 18.5)
      ..arcToPoint(const Offset(21, 18.5),
          radius: const Radius.elliptical(9, 2.5), clockwise: false)
      ..close(),
    Path()
      ..moveTo(21, 10.5)
      ..arcToPoint(const Offset(4.59, 3.47),
          radius: const Radius.elliptical(9, 2.5),
          rotation: 25.32,
          clockwise: false)
      ..arcToPoint(const Offset(21, 10.5),
          radius: const Radius.elliptical(9, 2.5),
          rotation: 25.32,
          clockwise: false),
    Path()
      ..moveTo(3, 10.5)
      ..arcToPoint(const Offset(9.527, 8.095),
          radius: const Radius.elliptical(9, 2.5)),
    Path()
      ..moveTo(9, 16.858)
      ..arcToPoint(const Offset(15, 16.858),
          radius: const Radius.circular(31), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Tin rocks on its base';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 19);
    canvas.rotate(pulse * 0.07);
    canvas.translate(-12, -19);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
