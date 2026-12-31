import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RectangleCircleIcon extends DrawIconBase {
  const RectangleCircleIcon({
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
      ..moveTo(14, 4)
      ..lineTo(14, 20)
      ..lineTo(3, 20)
      ..arcToPoint(const Offset(2, 19), radius: const Radius.circular(1))
      ..lineTo(2, 5)
      ..arcToPoint(const Offset(3, 4), radius: const Radius.circular(1))
      ..close(),
    Path()..addOval(Rect.fromCircle(center: const Offset(14, 12), radius: 8)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Circle contracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(14, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-14, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
