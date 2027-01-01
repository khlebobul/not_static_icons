import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SignpostBigIcon extends DrawIconBase {
  const SignpostBigIcon({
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
      ..moveTo(10, 9)
      ..lineTo(4, 9)
      ..lineTo(2, 7)
      ..lineTo(4, 5)
      ..lineTo(10, 5),
    Path()
      ..moveTo(14, 5)
      ..lineTo(20, 5)
      ..lineTo(22, 7)
      ..lineTo(20, 9)
      ..lineTo(14, 9),
    Path()
      ..moveTo(10, 22)
      ..lineTo(10, 4)
      ..arcToPoint(const Offset(14, 4),
          radius: const Radius.circular(2), largeArc: true)
      ..lineTo(14, 22),
    Path()
      ..moveTo(8, 22)
      ..lineTo(16, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Signs slide down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, 2.0 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
