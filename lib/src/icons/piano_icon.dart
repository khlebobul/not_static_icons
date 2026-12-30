import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PianoIcon extends DrawIconBase {
  const PianoIcon({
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
      ..moveTo(10, 13)
      ..lineTo(10, 17),
    Path()
      ..moveTo(14, 13)
      ..lineTo(14, 17),
    Path()
      ..moveTo(18, 13)
      ..lineTo(18, 17),
    Path()
      ..moveTo(2, 13)
      ..lineTo(22, 13),
    Path()
      ..moveTo(22, 11.5)
      ..arcToPoint(const Offset(18.5, 8),
          radius: const Radius.circular(3.5), clockwise: false)
      ..arcToPoint(const Offset(15.327, 6), radius: const Radius.circular(3.52))
      ..arcToPoint(const Offset(2, 9),
          radius: const Radius.circular(7), clockwise: false)
      ..lineTo(2, 19)
      ..arcToPoint(const Offset(4, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 21)
      ..arcToPoint(const Offset(22, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(6, 13)
      ..lineTo(6, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Middle keys press down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(0, 1.5 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
