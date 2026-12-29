import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessageSquareTextIcon extends DrawIconBase {
  const MessageSquareTextIcon({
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
      ..moveTo(7, 11)
      ..lineTo(17, 11),
    Path()
      ..moveTo(7, 15)
      ..lineTo(13, 15),
    Path()
      ..moveTo(7, 7)
      ..lineTo(15, 7),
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
