import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ImagePlayIcon extends DrawIconBase {
  const ImagePlayIcon({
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
      ..moveTo(15, 15.003)
      ..arcToPoint(const Offset(16.517, 14.144),
          radius: const Radius.circular(1))
      ..lineTo(21.514, 17.141)
      ..arcToPoint(const Offset(21.514, 18.859),
          radius: const Radius.circular(1))
      ..lineTo(16.517, 21.856)
      ..arcToPoint(const Offset(15, 20.996), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(21, 12.17)
      ..lineTo(21, 5)
      ..arcToPoint(const Offset(19, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 3)
      ..arcToPoint(const Offset(3, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 19)
      ..arcToPoint(const Offset(5, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(11, 21),
    Path()
      ..moveTo(6, 21)
      ..lineTo(11, 16),
    Path()..addOval(Rect.fromCircle(center: const Offset(9, 9), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription =>
      'Play button pulls back and springs forward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(-1.2 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
