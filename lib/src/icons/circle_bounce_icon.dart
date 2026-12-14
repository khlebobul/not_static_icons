import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CircleBounceIcon extends DrawIconBase {
  const CircleBounceIcon({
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
      ..moveTo(2, 13)
      ..cubicTo(4.5, 13.5, 7, 17, 7, 21)
      ..cubicTo(7, 18.84, 8.813, 13.464, 13, 9.707),
    Path()..addOval(Rect.fromCircle(center: const Offset(19, 6), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Ball bounces up from its trail';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(0, pulse * -0.9);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
