import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessageCircleExclamationPointIcon extends DrawIconBase {
  const MessageCircleExclamationPointIcon({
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
      ..moveTo(2.992, 16.342)
      ..arcToPoint(const Offset(3.086, 17.509),
          radius: const Radius.circular(2))
      ..lineTo(2.021, 20.799)
      ..arcToPoint(const Offset(3.257, 21.967),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6.67, 20.969)
      ..arcToPoint(const Offset(7.769, 21.061),
          radius: const Radius.circular(2))
      ..arcToPoint(const Offset(2.992, 16.342),
          radius: const Radius.circular(10), largeArc: true, clockwise: false),
    Path()
      ..moveTo(12, 8)
      ..lineTo(12, 12),
    Path()
      ..moveTo(12, 16)
      ..lineTo(12.01, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Exclamation stroke jumps';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -1.7 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
