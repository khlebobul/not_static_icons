import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MailCheckIcon extends DrawIconBase {
  const MailCheckIcon({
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
      ..moveTo(22, 13)
      ..lineTo(22, 6)
      ..arcToPoint(const Offset(20, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(2, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 18)
      ..cubicTo(2, 19.1, 2.9, 20, 4, 20)
      ..lineTo(12, 20),
    Path()
      ..moveTo(22, 7)
      ..lineTo(13.03, 12.7)
      ..arcToPoint(const Offset(10.97, 12.7),
          radius: const Radius.circular(1.94))
      ..lineTo(2, 7),
    Path()
      ..moveTo(16, 19)
      ..lineTo(18, 21)
      ..lineTo(22, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Check mark pops into place';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(22, 19);
    canvas.scale(1 + 0.27 * pulse);
    canvas.translate(-22, -19);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
