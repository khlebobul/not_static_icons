import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class EmiratiDirhamIcon extends DrawIconBase {
  const EmiratiDirhamIcon({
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
      ..moveTo(11, 4)
      ..arcToPoint(const Offset(11, 20), radius: const Radius.circular(8))
      ..lineTo(6.406, 20)
      ..arcToPoint(const Offset(6, 19.594), radius: const Radius.circular(0.4))
      ..lineTo(6, 4.406)
      ..arcToPoint(const Offset(6.406, 4), radius: const Radius.circular(0.4))
      ..close(),
    Path()
      ..moveTo(4, 10)
      ..lineTo(21, 10),
    Path()
      ..moveTo(4, 14)
      ..lineTo(21, 14),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Currency symbol pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    final scale = 1 + pulse * 0.12;
    canvas.scale(scale);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
