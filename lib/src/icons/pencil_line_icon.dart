import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PencilLineIcon extends DrawIconBase {
  const PencilLineIcon({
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
      ..moveTo(13, 21)
      ..lineTo(21, 21),
    Path()
      ..moveTo(15, 5)
      ..lineTo(19, 9),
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
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Underline extends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(21, 21);
    canvas.scale(1 + 0.45 * pulse);
    canvas.translate(-21, -21);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
