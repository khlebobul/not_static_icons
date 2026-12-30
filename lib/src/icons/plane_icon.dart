import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PlaneIcon extends DrawIconBase {
  const PlaneIcon({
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
      ..moveTo(17.8, 19.2)
      ..lineTo(16, 11)
      ..lineTo(19.5, 7.5)
      ..cubicTo(21, 6, 21.5, 4, 21, 3)
      ..cubicTo(20, 2.5, 18, 3, 16.5, 4.5)
      ..lineTo(13, 8)
      ..lineTo(4.8, 6.2)
      ..cubicTo(4.3, 6.1, 3.9, 6.3, 3.7, 6.7)
      ..lineTo(3.4, 7.2)
      ..cubicTo(3.2, 7.7, 3.3, 8.2, 3.7, 8.5)
      ..lineTo(9, 12)
      ..lineTo(7, 15)
      ..lineTo(4, 15)
      ..lineTo(3, 16)
      ..lineTo(6, 18)
      ..lineTo(8, 21)
      ..lineTo(9, 20)
      ..lineTo(9, 17)
      ..lineTo(12, 15)
      ..lineTo(15.5, 20.3)
      ..cubicTo(15.8, 20.7, 16.3, 20.8, 16.8, 20.6)
      ..lineTo(17.3, 20.4)
      ..cubicTo(17.7, 20.1, 17.9, 19.7, 17.8, 19.2),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Glides up and right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0.48 * pulse, -0.48 * pulse);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
