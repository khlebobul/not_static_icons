import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HandTruckIcon extends DrawIconBase {
  const HandTruckIcon({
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
      ..moveTo(15.614, 7.108)
      ..lineTo(13.499, 2.578)
      ..arcToPoint(const Offset(12.17, 2.094),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9.87, 3.167)
      ..arcToPoint(const Offset(9.386, 4.497),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(14.169, 14.744)
      ..arcToPoint(const Offset(15.498, 15.227),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(21.423, 12.462)
      ..arcToPoint(const Offset(21.906, 11.133),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(19.661, 6.323)
      ..arcToPoint(const Offset(18.332, 5.839),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11.501, 9.027),
    Path()
      ..moveTo(2, 3.268)
      ..arcToPoint(const Offset(4.812, 4.154), radius: const Radius.circular(2))
      ..lineTo(11.812, 19.154)
      ..arcToPoint(const Offset(14.471, 20.121),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 17.54),
    Path()..addOval(Rect.fromCircle(center: const Offset(10, 20), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cart tilts on its wheel';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(10, 20);
    canvas.rotate(-.09 * pulse);
    canvas.translate(-10, -20);
    canvas.translate(12, 12);
    canvas.scale(1 - .1 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
