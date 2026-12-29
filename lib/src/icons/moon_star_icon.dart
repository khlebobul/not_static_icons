import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MoonStarIcon extends DrawIconBase {
  const MoonStarIcon({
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
      ..moveTo(18, 5)
      ..lineTo(22, 5),
    Path()
      ..moveTo(20, 3)
      ..lineTo(20, 7),
    Path()
      ..moveTo(20.985, 12.486)
      ..arcToPoint(const Offset(11.512, 3.014),
          radius: const Radius.circular(9), largeArc: true)
      ..cubicTo(11.917, 2.992, 12.129, 3.474, 11.914, 3.817)
      ..arcToPoint(const Offset(20.182, 12.085),
          radius: const Radius.circular(6), clockwise: false)
      ..cubicTo(20.526, 11.87, 21.007, 12.081, 20.985, 12.486),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Star twinkles beside the moon';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(20, 5);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-20, -5);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
