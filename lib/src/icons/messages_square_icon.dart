import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessagesSquareIcon extends DrawIconBase {
  const MessagesSquareIcon({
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
      ..moveTo(16, 10)
      ..arcToPoint(const Offset(14, 12), radius: const Radius.circular(2))
      ..lineTo(6.828, 12)
      ..arcToPoint(const Offset(5.414, 12.586),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3.212, 14.788)
      ..arcToPoint(const Offset(2, 14.286), radius: const Radius.circular(0.71))
      ..lineTo(2, 4)
      ..arcToPoint(const Offset(4, 2), radius: const Radius.circular(2))
      ..lineTo(14, 2)
      ..arcToPoint(const Offset(16, 4), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(20, 9)
      ..arcToPoint(const Offset(22, 11), radius: const Radius.circular(2))
      ..lineTo(22, 21.286)
      ..arcToPoint(const Offset(20.788, 21.788),
          radius: const Radius.circular(0.71))
      ..lineTo(18.586, 19.586)
      ..arcToPoint(const Offset(17.172, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(10, 19)
      ..arcToPoint(const Offset(8, 17), radius: const Radius.circular(2))
      ..lineTo(8, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription =>
      'Front bubble slides toward the other message';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(1.6 * pulse, 1.6 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
