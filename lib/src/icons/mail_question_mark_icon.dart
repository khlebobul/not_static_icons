import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MailQuestionMarkIcon extends DrawIconBase {
  const MailQuestionMarkIcon({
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
      ..moveTo(22, 10.35)
      ..lineTo(22, 6)
      ..arcToPoint(const Offset(20, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(2, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 18)
      ..arcToPoint(const Offset(4, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(16.3, 20),
    Path()
      ..moveTo(22, 7)
      ..lineTo(13.03, 12.7)
      ..arcToPoint(const Offset(10.97, 12.7), radius: const Radius.circular(2))
      ..lineTo(2, 7),
    Path()
      ..moveTo(20, 18.5)
      ..cubicTo(20.5, 17.5, 22, 17.5, 22, 16)
      ..arcToPoint(const Offset(20, 14),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(18, 15),
          radius: const Radius.circular(2.5), clockwise: false),
    Path()
      ..moveTo(20, 22)
      ..lineTo(20.01, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Question mark tilts above its dot';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(20, 19);
    canvas.rotate(-0.36 * pulse);
    canvas.translate(-20, -19);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
