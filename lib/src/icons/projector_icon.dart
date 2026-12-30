import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ProjectorIcon extends DrawIconBase {
  const ProjectorIcon({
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
      ..moveTo(5, 7)
      ..lineTo(3, 5),
    Path()
      ..moveTo(9, 6)
      ..lineTo(9, 3),
    Path()
      ..moveTo(13, 7)
      ..lineTo(15, 5),
    Path()..addOval(Rect.fromCircle(center: const Offset(9, 13), radius: 3)),
    Path()
      ..moveTo(11.83, 12)
      ..lineTo(20, 12)
      ..arcToPoint(const Offset(22, 14), radius: const Radius.circular(2))
      ..lineTo(22, 18)
      ..arcToPoint(const Offset(20, 20), radius: const Radius.circular(2))
      ..lineTo(4, 20)
      ..arcToPoint(const Offset(2, 18), radius: const Radius.circular(2))
      ..lineTo(2, 14)
      ..arcToPoint(const Offset(4, 12), radius: const Radius.circular(2))
      ..lineTo(6.17, 12),
    Path()
      ..moveTo(16, 16)
      ..lineTo(18, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Light rays flash';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    paint.color =
        paint.color.withValues(alpha: paint.color.a * (1 - 0.85 * pulse));
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
  }
}
