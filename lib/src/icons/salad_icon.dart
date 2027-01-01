import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SaladIcon extends DrawIconBase {
  const SaladIcon({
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
      ..moveTo(19.496, 12)
      ..arcToPoint(const Offset(19.895, 9.786),
          radius: const Radius.circular(2.5), clockwise: false)
      ..arcToPoint(const Offset(20.32, 6.5),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(19, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(17.5, 3.68),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(14.213, 4.104),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(11.024, 6.164),
          radius: const Radius.circular(2.5), clockwise: false)
      ..arcToPoint(const Offset(12, 12),
          radius: const Radius.circular(3), clockwise: false)
      ..lineTo(16, 8),
    Path()
      ..moveTo(4, 12)
      ..arcToPoint(const Offset(3.01, 13.133),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(12, 21),
          radius: const Radius.circular(9), clockwise: false)
      ..arcToPoint(const Offset(20.99, 13.133),
          radius: const Radius.circular(9), clockwise: false)
      ..arcToPoint(const Offset(20, 12),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(7, 21)
      ..lineTo(17, 21),
    Path()
      ..moveTo(9.85, 6.907)
      ..arcToPoint(const Offset(5.05, 12),
          radius: const Radius.circular(3.5), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Leaves sway';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(0.08 * wave);
    canvas.translate(-12.0, -12.0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
