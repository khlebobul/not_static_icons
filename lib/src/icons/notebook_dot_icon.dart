import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NotebookDotIcon extends DrawIconBase {
  const NotebookDotIcon({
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
      ..moveTo(16, 11.75)
      ..lineTo(16, 22),
    Path()
      ..moveTo(2, 10)
      ..lineTo(6, 10),
    Path()
      ..moveTo(2, 14)
      ..lineTo(6, 14),
    Path()
      ..moveTo(2, 18)
      ..lineTo(6, 18),
    Path()
      ..moveTo(2, 6)
      ..lineTo(6, 6),
    Path()
      ..moveTo(20, 11.75)
      ..lineTo(20, 20)
      ..arcToPoint(const Offset(18, 22), radius: const Radius.circular(2))
      ..lineTo(6, 22)
      ..arcToPoint(const Offset(4, 20), radius: const Radius.circular(2))
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(6, 2), radius: const Radius.circular(2))
      ..lineTo(11.65, 2),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 5), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Notification dot pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(18, 5);
    canvas.scale(1 - 0.35 * pulse);
    canvas.translate(-18, -5);
    canvas.drawPath(_paths[6], paint);
    canvas.restore();
  }
}
