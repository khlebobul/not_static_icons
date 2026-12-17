import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Heading2Icon extends DrawIconBase {
  const Heading2Icon({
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
      ..moveTo(4, 12)
      ..lineTo(12, 12),
    Path()
      ..moveTo(4, 18)
      ..lineTo(4, 6),
    Path()
      ..moveTo(12, 18)
      ..lineTo(12, 6),
    Path()
      ..moveTo(21, 18)
      ..lineTo(17, 18)
      ..cubicTo(17, 14, 21, 15, 21, 12)
      ..cubicTo(21, 10.5, 19, 9.5, 17, 11),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Level number rises beside the heading';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -4 * pulse);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
