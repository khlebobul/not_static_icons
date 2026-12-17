import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HandHelpingIcon extends DrawIconBase {
  const HandHelpingIcon({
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
      ..moveTo(11, 12)
      ..lineTo(13, 12)
      ..arcToPoint(const Offset(13, 8),
          radius: const Radius.circular(2), largeArc: true, clockwise: false)
      ..lineTo(10, 8)
      ..cubicTo(9.4, 8, 8.9, 8.2, 8.6, 8.6)
      ..lineTo(3, 14),
    Path()
      ..moveTo(7, 18)
      ..lineTo(8.6, 16.6)
      ..cubicTo(8.9, 16.2, 9.4, 16, 10, 16)
      ..lineTo(14, 16)
      ..cubicTo(15.1, 16, 16.1, 15.6, 16.8, 14.8)
      ..lineTo(21.4, 10.4)
      ..arcToPoint(const Offset(18.65, 7.49),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(14.45, 11.39),
    Path()
      ..moveTo(2, 13)
      ..lineTo(8, 19),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Palm reaches up';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, -2 * pulse);
    canvas.translate(5, 16);
    canvas.rotate(-.06 * pulse);
    canvas.translate(-5, -16);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
