import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StickyNoteIcon extends DrawIconBase {
  const StickyNoteIcon({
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
      ..moveTo(21, 9)
      ..arcToPoint(const Offset(20.294, 7.294),
          radius: const Radius.circular(2.4), clockwise: false)
      ..lineTo(16.706, 3.706)
      ..arcToPoint(const Offset(15, 3),
          radius: const Radius.circular(2.4), clockwise: false)
      ..lineTo(5, 3)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(5, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(19, 21)
      ..arcToPoint(const Offset(21, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()
      ..moveTo(15, 3)
      ..lineTo(15, 8)
      ..arcToPoint(const Offset(16, 9),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(21, 9),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Fold grows';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(21.0, 3.0);
    canvas.scale(1 + 0.23 * pulse);
    canvas.translate(-21.0, -3.0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
