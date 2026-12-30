import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PickaxeIcon extends DrawIconBase {
  const PickaxeIcon({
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
      ..moveTo(14, 13)
      ..lineTo(5.619, 21.38)
      ..arcToPoint(const Offset(2.618, 18.38), radius: const Radius.circular(1))
      ..lineTo(11, 9.999),
    Path()
      ..moveTo(15.973, 4.027)
      ..arcToPoint(const Offset(5.902, 2.373),
          radius: const Radius.circular(13), clockwise: false)
      ..cubicTo(4.504, 2.715, 4.81, 4.531, 6.179, 4.974)
      ..arcToPoint(const Offset(12.001, 7.998),
          radius: const Radius.circular(19.9)),
    Path()
      ..moveTo(16.001, 11.999)
      ..arcToPoint(const Offset(19.025, 17.823),
          radius: const Radius.circular(19.9))
      ..cubicTo(19.469, 19.192, 21.285, 19.499, 21.628, 18.101)
      ..arcToPoint(const Offset(20, 8.069),
          radius: const Radius.circular(13), clockwise: false),
    Path()
      ..moveTo(18.352, 3.352)
      ..arcToPoint(const Offset(16.648, 3.352),
          radius: const Radius.circular(1.205), clockwise: false)
      ..lineTo(11.352, 8.648)
      ..arcToPoint(const Offset(11.352, 10.352),
          radius: const Radius.circular(1.205), clockwise: false)
      ..lineTo(13.648, 12.648)
      ..arcToPoint(const Offset(15.352, 12.648),
          radius: const Radius.circular(1.205), clockwise: false)
      ..lineTo(20.648, 7.352)
      ..arcToPoint(const Offset(20.648, 5.648),
          radius: const Radius.circular(1.205), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pickaxe swings';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.1 * pulse);
    canvas.rotate(0.13 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
