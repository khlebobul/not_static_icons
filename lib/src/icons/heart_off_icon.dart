import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HeartOffIcon extends DrawIconBase {
  const HeartOffIcon({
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
      ..moveTo(10.5, 4.893)
      ..arcToPoint(const Offset(11.591, 5.824),
          radius: const Radius.circular(5.5))
      ..arcToPoint(const Offset(12.409, 5.824),
          radius: const Radius.circular(0.56), clockwise: false)
      ..arcToPoint(const Offset(22, 9.5), radius: const Radius.circular(5.49))
      ..cubicTo(22, 11.372, 20.998, 12.856, 19.813, 14.155),
    Path()
      ..moveTo(16.967, 16.967)
      ..lineTo(13.508, 20.313)
      ..arcToPoint(const Offset(10.508, 20.332),
          radius: const Radius.circular(2))
      ..lineTo(5, 15)
      ..cubicTo(3.5, 13.5, 2, 11.8, 2, 9.5)
      ..arcToPoint(const Offset(4.747, 4.739),
          radius: const Radius.circular(5.5)),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Diagonal slash contracts and returns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - .52 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
