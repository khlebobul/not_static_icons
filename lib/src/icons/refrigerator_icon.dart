import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RefrigeratorIcon extends DrawIconBase {
  const RefrigeratorIcon({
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
      ..moveTo(5, 6)
      ..arcToPoint(const Offset(9, 2), radius: const Radius.circular(4))
      ..lineTo(15, 2)
      ..arcToPoint(const Offset(19, 6), radius: const Radius.circular(4))
      ..lineTo(19, 20)
      ..arcToPoint(const Offset(17, 22), radius: const Radius.circular(2))
      ..lineTo(7, 22)
      ..arcToPoint(const Offset(5, 20), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(5, 10)
      ..lineTo(19, 10),
    Path()
      ..moveTo(15, 7)
      ..lineTo(15, 13),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Door divider rises';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(0, -2 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
