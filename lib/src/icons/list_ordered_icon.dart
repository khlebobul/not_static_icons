import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListOrderedIcon extends DrawIconBase {
  const ListOrderedIcon({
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
      ..moveTo(11, 5)
      ..lineTo(21, 5),
    Path()
      ..moveTo(11, 12)
      ..lineTo(21, 12),
    Path()
      ..moveTo(11, 19)
      ..lineTo(21, 19),
    Path()
      ..moveTo(4, 4)
      ..lineTo(5, 4)
      ..lineTo(5, 9),
    Path()
      ..moveTo(4, 9)
      ..lineTo(6, 9),
    Path()
      ..moveTo(6.5, 20)
      ..lineTo(3.4, 20)
      ..cubicTo(3.4, 19, 6, 18.075, 6, 16.5)
      ..arcToPoint(const Offset(3.4, 15.48),
          radius: const Radius.circular(1.5), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Outer rows shorten and expand';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(11, 0);
    canvas.scale(1 - 0.42 * pulse, 1);
    canvas.translate(-11, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
