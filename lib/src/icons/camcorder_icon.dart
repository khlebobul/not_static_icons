import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class CamcorderIcon extends DrawIconBase {
  const CamcorderIcon({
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
      ..moveTo(12, 14.472)
      ..lineTo(12, 18)
      ..arcToPoint(const Offset(10, 20), radius: const Radius.circular(2))
      ..lineTo(5.914, 20)
      ..arcToPoint(const Offset(3.914, 18), radius: const Radius.circular(2))
      ..lineTo(3.914, 14.394),
    Path()
      ..moveTo(12, 16)
      ..lineTo(20, 16)
      ..arcToPoint(const Offset(22, 14),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 10)
      ..arcToPoint(const Offset(20, 8),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(13.659, 8),
    Path()..addOval(Rect.fromCircle(center: const Offset(8, 10), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(8, 10), radius: 6)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lens zooms in';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(8, 10);
    canvas.scale(1 + 0.85 * pulse);
    canvas.translate(-8, -10);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
