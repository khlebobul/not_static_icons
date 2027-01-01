import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SproutIcon extends DrawIconBase {
  const SproutIcon({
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
      ..moveTo(14, 9.536)
      ..lineTo(14, 7)
      ..arcToPoint(const Offset(18, 3), radius: const Radius.circular(4))
      ..lineTo(19.5, 3)
      ..arcToPoint(const Offset(20, 3.5), radius: const Radius.circular(0.5))
      ..lineTo(20, 5)
      ..arcToPoint(const Offset(16, 9), radius: const Radius.circular(4))
      ..arcToPoint(const Offset(12, 13),
          radius: const Radius.circular(4), clockwise: false)
      ..cubicTo(12, 15, 13, 16, 13, 18)
      ..arcToPoint(const Offset(12, 21), radius: const Radius.circular(5)),
    Path()
      ..moveTo(4, 9)
      ..arcToPoint(const Offset(12, 13), radius: const Radius.circular(5))
      ..arcToPoint(const Offset(4, 9), radius: const Radius.circular(5)),
    Path()
      ..moveTo(5, 21)
      ..lineTo(19, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Leaves sway';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12.0, 21.0);
    canvas.rotate(0.06 * wave);
    canvas.translate(-12.0, -21.0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
