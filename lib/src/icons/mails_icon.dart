import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MailsIcon extends DrawIconBase {
  const MailsIcon({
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
      ..moveTo(17, 19)
      ..arcToPoint(const Offset(15, 21), radius: const Radius.circular(2))
      ..lineTo(4, 21)
      ..arcToPoint(const Offset(2, 19), radius: const Radius.circular(2))
      ..lineTo(2, 11)
      ..arcToPoint(const Offset(3, 9.268), radius: const Radius.circular(2)),
    Path()
      ..moveTo(22, 5.5)
      ..lineTo(15.581, 9.679)
      ..arcToPoint(const Offset(13.419, 9.679),
          radius: const Radius.circular(2))
      ..lineTo(7, 5.5),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(7, 3, 15, 12), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Front envelope slides over the stack';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(-1.8 * pulse, 1.8 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
