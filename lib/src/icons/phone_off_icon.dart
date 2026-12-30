import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PhoneOffIcon extends DrawIconBase {
  const PhoneOffIcon({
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
      ..moveTo(10.1, 13.9)
      ..arcToPoint(const Offset(13.832, 16.568),
          radius: const Radius.circular(14), clockwise: false)
      ..arcToPoint(const Offset(15.045, 16.265),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(15.4, 15.8)
      ..arcToPoint(const Offset(17, 15), radius: const Radius.circular(2))
      ..lineTo(20, 15)
      ..arcToPoint(const Offset(22, 17), radius: const Radius.circular(2))
      ..lineTo(22, 20)
      ..arcToPoint(const Offset(20, 22), radius: const Radius.circular(2))
      ..arcToPoint(const Offset(7.272, 16.728),
          radius: const Radius.circular(18)),
    Path()
      ..moveTo(22, 2)
      ..lineTo(2, 22),
    Path()
      ..moveTo(4.76, 13.582)
      ..arcToPoint(const Offset(2, 4), radius: const Radius.circular(18))
      ..arcToPoint(const Offset(4, 2), radius: const Radius.circular(2))
      ..lineTo(7, 2)
      ..arcToPoint(const Offset(9, 4), radius: const Radius.circular(2))
      ..lineTo(9, 7)
      ..arcToPoint(const Offset(8.2, 8.6), radius: const Radius.circular(2))
      ..lineTo(7.732, 8.951)
      ..arcToPoint(const Offset(7.44, 10.184),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(7.684, 10.657),
          radius: const Radius.circular(14), clockwise: false),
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
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
