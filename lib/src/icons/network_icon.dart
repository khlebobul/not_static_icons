import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NetworkIcon extends DrawIconBase {
  const NetworkIcon({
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
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(16, 16, 6, 6), const Radius.circular(1))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 16, 6, 6), const Radius.circular(1))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(9, 2, 6, 6), const Radius.circular(1))),
    Path()
      ..moveTo(5, 16)
      ..lineTo(5, 13)
      ..arcToPoint(const Offset(6, 12), radius: const Radius.circular(1))
      ..lineTo(18, 12)
      ..arcToPoint(const Offset(19, 13), radius: const Radius.circular(1))
      ..lineTo(19, 16),
    Path()
      ..moveTo(12, 12)
      ..lineTo(12, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Top node contracts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 8);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -8);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
