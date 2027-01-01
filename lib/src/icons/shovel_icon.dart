import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShovelIcon extends DrawIconBase {
  const ShovelIcon({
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
      ..moveTo(21.56, 4.56)
      ..arcToPoint(const Offset(21.56, 6.682),
          radius: const Radius.circular(1.5))
      ..lineTo(21.09, 7.152)
      ..arcToPoint(const Offset(16.878, 7.122),
          radius: const Radius.circular(3))
      ..arcToPoint(const Offset(16.878, 2.879),
          radius: const Radius.circular(3))
      ..lineTo(17.318, 2.439)
      ..arcToPoint(const Offset(19.439, 2.439),
          radius: const Radius.circular(1.5))
      ..close(),
    Path()
      ..moveTo(3, 22)
      ..arcToPoint(const Offset(2, 21), radius: const Radius.circular(1))
      ..lineTo(2, 17.414)
      ..arcToPoint(const Offset(2.293, 16.707),
          radius: const Radius.circular(1))
      ..lineTo(5.648, 13.352)
      ..arcToPoint(const Offset(7.352, 13.352),
          radius: const Radius.circular(1.205))
      ..lineTo(10.648, 16.648)
      ..arcToPoint(const Offset(10.648, 18.352),
          radius: const Radius.circular(1.205))
      ..lineTo(7.293, 21.707)
      ..arcToPoint(const Offset(6.586, 22), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(9, 15)
      ..lineTo(16.879, 7.122),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Shovel digs in';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(3.0, 21.0);
    canvas.scale(1 - 0.16 * pulse);
    canvas.translate(-3.0, -21.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
