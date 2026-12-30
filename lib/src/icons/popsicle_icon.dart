import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PopsicleIcon extends DrawIconBase {
  const PopsicleIcon({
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
      ..moveTo(18.6, 14.4)
      ..cubicTo(19.4, 13.6, 19.4, 12.4, 18.6, 11.6)
      ..lineTo(10.5, 3.5)
      ..arcToPoint(const Offset(3.4, 10.6),
          radius: const Radius.circular(4.95), largeArc: true, clockwise: false)
      ..lineTo(11.5, 18.7)
      ..cubicTo(12.4, 19.4, 13.6, 19.4, 14.4, 18.6)
      ..close(),
    Path()
      ..moveTo(22, 22)
      ..lineTo(16.5, 16.5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Ice pop tilts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.045 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
