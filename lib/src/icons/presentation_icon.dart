import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PresentationIcon extends DrawIconBase {
  const PresentationIcon({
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
      ..moveTo(2, 3)
      ..lineTo(22, 3),
    Path()
      ..moveTo(21, 3)
      ..lineTo(21, 14)
      ..arcToPoint(const Offset(19, 16), radius: const Radius.circular(2))
      ..lineTo(5, 16)
      ..arcToPoint(const Offset(3, 14), radius: const Radius.circular(2))
      ..lineTo(3, 3),
    Path()
      ..moveTo(7, 21)
      ..lineTo(12, 16)
      ..lineTo(17, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Screen rolls up';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(12, 3);
    canvas.scale(1, 1 - 0.17 * pulse);
    canvas.translate(-12, -3);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
