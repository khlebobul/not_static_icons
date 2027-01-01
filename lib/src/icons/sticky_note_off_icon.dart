import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StickyNoteOffIcon extends DrawIconBase {
  const StickyNoteOffIcon({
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
      ..moveTo(15, 3)
      ..lineTo(15, 8)
      ..arcToPoint(const Offset(16, 9),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(21, 9),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(3.586, 3.586)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(5, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 21)
      ..arcToPoint(const Offset(20.414, 20.414),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(8.656, 3)
      ..lineTo(15, 3)
      ..arcToPoint(const Offset(16.706, 3.706),
          radius: const Radius.circular(2.4))
      ..lineTo(20.294, 7.294)
      ..arcToPoint(const Offset(21, 9), radius: const Radius.circular(2.4))
      ..lineTo(21, 15.344),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
