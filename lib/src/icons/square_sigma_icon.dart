import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareSigmaIcon extends DrawIconBase {
  const SquareSigmaIcon({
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
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
    Path()
      ..moveTo(15, 9)
      ..arcToPoint(const Offset(14.001, 8),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9.499, 8)
      ..arcToPoint(const Offset(9.083, 8.777),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(10.857, 11.447)
      ..arcToPoint(const Offset(10.857, 12.554),
          radius: const Radius.circular(1))
      ..lineTo(9.083, 15.224)
      ..arcToPoint(const Offset(9.499, 16),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(14.101, 16)
      ..arcToPoint(const Offset(15.001, 15.1),
          radius: const Radius.circular(0.9), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Sigma leans';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(0, 12);
    canvas.skew(-0.2 * pulse, 0);
    canvas.translate(0, -12);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
