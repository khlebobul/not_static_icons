import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessageCircleQuestionMarkIcon extends DrawIconBase {
  const MessageCircleQuestionMarkIcon({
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
      ..moveTo(9, 9.5)
      ..arcToPoint(const Offset(15, 9.5),
          radius: const Radius.elliptical(3, 2.5))
      ..cubicTo(15, 11.5, 13, 11.5, 12, 13),
    Path()
      ..moveTo(12, 17)
      ..lineTo(12.01, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Question mark tilts above the dot';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 13);
    canvas.rotate(0.29 * wave);
    canvas.translate(-12, -13);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
