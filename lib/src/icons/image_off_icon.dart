import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ImageOffIcon extends DrawIconBase {
  const ImageOffIcon({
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
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(10.41, 10.41)
      ..arcToPoint(const Offset(7.58, 7.58),
          radius: const Radius.circular(2), largeArc: true),
    Path()
      ..moveTo(13.5, 13.5)
      ..lineTo(6, 21),
    Path()
      ..moveTo(18, 12)
      ..lineTo(21, 15),
    Path()
      ..moveTo(3.59, 3.59)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(5, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 21)
      ..cubicTo(19.55, 21, 20.052, 20.78, 20.41, 20.41),
    Path()
      ..moveTo(21, 15)
      ..lineTo(21, 5)
      ..arcToPoint(const Offset(19, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(9, 3),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Diagonal slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.22 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
