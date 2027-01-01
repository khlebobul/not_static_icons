import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StickyNotesIcon extends DrawIconBase {
  const StickyNotesIcon({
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
      ..moveTo(10, 8)
      ..arcToPoint(const Offset(11.706, 8.706),
          radius: const Radius.circular(2.4))
      ..lineTo(15.294, 12.294)
      ..arcToPoint(const Offset(16, 14), radius: const Radius.circular(2.4))
      ..lineTo(16, 20)
      ..arcToPoint(const Offset(14, 22), radius: const Radius.circular(2))
      ..lineTo(4, 22)
      ..arcToPoint(const Offset(2, 20), radius: const Radius.circular(2))
      ..lineTo(2, 10)
      ..arcToPoint(const Offset(4, 8), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(10, 8)
      ..lineTo(10, 13)
      ..arcToPoint(const Offset(11, 14),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16, 14),
    Path()
      ..moveTo(8, 4)
      ..arcToPoint(const Offset(10, 2), radius: const Radius.circular(2))
      ..lineTo(16, 2)
      ..arcToPoint(const Offset(17.706, 2.706),
          radius: const Radius.circular(2.4))
      ..lineTo(21.294, 6.294)
      ..arcToPoint(const Offset(22, 8), radius: const Radius.circular(2.4))
      ..lineTo(22, 14)
      ..arcToPoint(const Offset(20, 16), radius: const Radius.circular(2)),
    Path()
      ..moveTo(16, 2)
      ..lineTo(16, 7)
      ..arcToPoint(const Offset(17, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(22, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Notes overlap';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(1.6 * pulse, -1.6 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
