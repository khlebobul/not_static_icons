import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MosqueIcon extends DrawIconBase {
  const MosqueIcon({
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
      ..moveTo(12.268, 2)
      ..arcToPoint(const Offset(15.733, 4),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(14, 5)
      ..lineTo(14, 8),
    Path()
      ..moveTo(16, 22)
      ..lineTo(16, 19)
      ..arcToPoint(const Offset(12, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12, 22),
    Path()
      ..moveTo(21, 13)
      ..cubicTo(20.338, 11.503, 19.334, 10.247, 18.1, 9.37)
      ..cubicTo(16.825, 8.47, 15.422, 8, 14, 8)
      ..cubicTo(12.578, 8, 11.174, 8.47, 9.9, 9.37)
      ..cubicTo(8.668, 10.248, 7.663, 11.504, 7, 13)
      ..close(),
    Path()
      ..moveTo(3, 9)
      ..lineTo(7, 9),
    Path()
      ..moveTo(7, 22)
      ..lineTo(7, 6)
      ..arcToPoint(const Offset(5, 2),
          radius: const Radius.circular(5), clockwise: false)
      ..arcToPoint(const Offset(3, 6),
          radius: const Radius.circular(5), clockwise: false)
      ..lineTo(3, 20)
      ..arcToPoint(const Offset(5, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 22)
      ..arcToPoint(const Offset(21, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21, 13),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Crescent turns over the dome';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(14, 3.5);
    canvas.rotate(-0.6 * pulse);
    canvas.translate(-14, -3.5);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
