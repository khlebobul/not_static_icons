import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LinkHorizontalBrokenIcon extends DrawIconBase {
  const LinkHorizontalBrokenIcon({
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
      ..moveTo(15, 7)
      ..lineTo(17, 7)
      ..arcToPoint(const Offset(17, 17), radius: const Radius.circular(5))
      ..lineTo(15, 17)
      ..moveTo(9, 17)
      ..lineTo(7, 17)
      ..arcToPoint(const Offset(7, 7), radius: const Radius.circular(5))
      ..lineTo(9, 7),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Broken ends pull inward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 0);
    canvas.scale(1 - 0.22 * pulse, 1);
    canvas.translate(-12, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
