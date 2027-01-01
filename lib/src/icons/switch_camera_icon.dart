import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SwitchCameraIcon extends DrawIconBase {
  const SwitchCameraIcon({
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
      ..moveTo(11, 19)
      ..lineTo(4, 19)
      ..arcToPoint(const Offset(2, 17), radius: const Radius.circular(2))
      ..lineTo(2, 7)
      ..arcToPoint(const Offset(4, 5), radius: const Radius.circular(2))
      ..lineTo(9, 5),
    Path()
      ..moveTo(13, 5)
      ..lineTo(20, 5)
      ..arcToPoint(const Offset(22, 7), radius: const Radius.circular(2))
      ..lineTo(22, 17)
      ..arcToPoint(const Offset(20, 19), radius: const Radius.circular(2))
      ..lineTo(15, 19),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 3)),
    Path()
      ..moveTo(18, 22)
      ..lineTo(15, 19)
      ..lineTo(18, 16),
    Path()
      ..moveTo(6, 2)
      ..lineTo(9, 5)
      ..lineTo(6, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrows converge';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1 - 0.18 * pulse);
    canvas.translate(-12.0, -12.0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
