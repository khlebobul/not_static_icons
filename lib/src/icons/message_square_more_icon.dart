import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessageSquareMoreIcon extends DrawIconBase {
  const MessageSquareMoreIcon({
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
      ..moveTo(22, 17)
      ..arcToPoint(const Offset(20, 19), radius: const Radius.circular(2))
      ..lineTo(6.828, 19)
      ..arcToPoint(const Offset(5.414, 19.586),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3.212, 21.788)
      ..arcToPoint(const Offset(2, 21.286), radius: const Radius.circular(0.71))
      ..lineTo(2, 5)
      ..arcToPoint(const Offset(4, 3), radius: const Radius.circular(2))
      ..lineTo(20, 3)
      ..arcToPoint(const Offset(22, 5), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(12, 11)
      ..lineTo(12.01, 11),
    Path()
      ..moveTo(16, 11)
      ..lineTo(16.01, 11),
    Path()
      ..moveTo(8, 11)
      ..lineTo(8.01, 11),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Typing dots bounce in alternation';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(0, -2 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, 1.5 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
