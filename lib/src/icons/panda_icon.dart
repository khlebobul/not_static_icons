import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PandaIcon extends DrawIconBase {
  const PandaIcon({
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
      ..moveTo(11.25, 17.25)
      ..lineTo(12.75, 17.25)
      ..lineTo(12, 18)
      ..close(),
    Path()
      ..moveTo(15, 12)
      ..lineTo(17, 14),
    Path()
      ..moveTo(17.902, 6.599)
      ..arcToPoint(const Offset(17.402, 6.099),
          radius: const Radius.circular(8), clockwise: false),
    Path()
      ..moveTo(2, 14.5)
      ..cubicTo(2, 19.47, 6.48, 22, 12, 22)
      ..cubicTo(17.52, 22, 22, 19.47, 22, 14.5)
      ..arcToPoint(const Offset(20.7, 9.67),
          radius: const Radius.circular(10), clockwise: false)
      ..arcToPoint(const Offset(13.65, 4.17),
          radius: const Radius.circular(4.5), largeArc: true, clockwise: false)
      ..arcToPoint(const Offset(10.35, 4.17),
          radius: const Radius.circular(8), clockwise: false)
      ..arcToPoint(const Offset(3.31, 9.67),
          radius: const Radius.circular(4.5), largeArc: true, clockwise: false)
      ..arcToPoint(const Offset(2, 14.5),
          radius: const Radius.circular(10), clockwise: false),
    Path()
      ..moveTo(6.099, 6.599)
      ..arcToPoint(const Offset(6.599, 6.099),
          radius: const Radius.circular(8)),
    Path()
      ..moveTo(9, 12)
      ..lineTo(7, 14),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Panda tilts its head';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.08 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
