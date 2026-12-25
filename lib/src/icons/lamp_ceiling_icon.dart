import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LampCeilingIcon extends DrawIconBase {
  const LampCeilingIcon({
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
      ..moveTo(12, 2)
      ..lineTo(12, 7),
    Path()
      ..moveTo(14.829, 15.998)
      ..arcToPoint(const Offset(9.171, 15.998),
          radius: const Radius.circular(3), largeArc: true),
    Path()
      ..moveTo(20.92, 14.606)
      ..arcToPoint(const Offset(20, 16), radius: const Radius.circular(1))
      ..lineTo(4, 16)
      ..arcToPoint(const Offset(3.08, 14.606), radius: const Radius.circular(1))
      ..lineTo(6.08, 7.606)
      ..arcToPoint(const Offset(7, 7), radius: const Radius.circular(1))
      ..lineTo(17, 7)
      ..arcToPoint(const Offset(17.92, 7.606), radius: const Radius.circular(1))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lampshade swings from side to side';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 2);
    canvas.rotate(0.12 * wave);
    canvas.translate(-12, -2);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
