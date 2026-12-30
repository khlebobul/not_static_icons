import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PencilRulerIcon extends DrawIconBase {
  const PencilRulerIcon({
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
      ..moveTo(13, 7)
      ..lineTo(8.7, 2.7)
      ..arcToPoint(const Offset(5.3, 2.7),
          radius: const Radius.circular(2.41), clockwise: false)
      ..lineTo(2.7, 5.3)
      ..arcToPoint(const Offset(2.7, 8.7),
          radius: const Radius.circular(2.41), clockwise: false)
      ..lineTo(7, 13),
    Path()
      ..moveTo(8, 6)
      ..lineTo(10, 4),
    Path()
      ..moveTo(18, 16)
      ..lineTo(20, 14),
    Path()
      ..moveTo(17, 11)
      ..lineTo(21.3, 15.3)
      ..cubicTo(22.24, 16.24, 22.24, 17.76, 21.3, 18.7)
      ..lineTo(18.7, 21.3)
      ..cubicTo(17.76, 22.24, 16.24, 22.24, 15.3, 21.3)
      ..lineTo(11, 17),
    Path()
      ..moveTo(21.174, 6.812)
      ..arcToPoint(const Offset(17.188, 2.825),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(3.842, 16.174)
      ..arcToPoint(const Offset(3.342, 17.004),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2.021, 21.356)
      ..arcToPoint(const Offset(2.644, 21.978),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(6.997, 20.658)
      ..arcToPoint(const Offset(7.827, 20.161),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(15, 5)
      ..lineTo(19, 9),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pencil slides along the ruler';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(-0.5 * pulse, 0.5 * pulse);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
