import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Heading5Icon extends DrawIconBase {
  const Heading5Icon({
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
      ..moveTo(17, 13)
      ..lineTo(17, 10)
      ..lineTo(21, 10),
    Path()
      ..moveTo(17, 17.7)
      ..cubicTo(17.4, 17.9, 17.8, 18, 18.3, 18)
      ..cubicTo(19.8, 18, 21, 16.9, 21, 15.5)
      ..cubicTo(21, 14.1, 19.8, 13, 18.3, 13)
      ..lineTo(17, 13),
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
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
