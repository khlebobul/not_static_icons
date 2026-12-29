import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessageCircleTextIcon extends DrawIconBase {
  const MessageCircleTextIcon({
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
      ..moveTo(3.086, 17.509)
      ..arcToPoint(const Offset(2.992, 16.342),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(7.769, 21.061),
          radius: const Radius.circular(10), largeArc: true)
      ..arcToPoint(const Offset(6.67, 20.969),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3.257, 21.967)
      ..arcToPoint(const Offset(2.021, 20.799),
          radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(8, 12)
      ..lineTo(17, 12),
    Path()
      ..moveTo(8, 16)
      ..lineTo(13, 16),
    Path()
      ..moveTo(8, 8)
      ..lineTo(15, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Text lines shorten from the right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(7, 0);
    canvas.scale(1 - 0.38 * pulse, 1);
    canvas.translate(-7, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
