import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RecycleIcon extends DrawIconBase {
  const RecycleIcon({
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
      ..moveTo(7, 19)
      ..lineTo(4.815, 19)
      ..arcToPoint(const Offset(3.245, 18.119),
          radius: const Radius.circular(1.83))
      ..arcToPoint(const Offset(3.241, 16.335),
          radius: const Radius.circular(1.79))
      ..lineTo(7.196, 9.5),
    Path()
      ..moveTo(11, 19)
      ..lineTo(19.203, 19)
      ..arcToPoint(const Offset(20.759, 18.11),
          radius: const Radius.circular(1.83), clockwise: false)
      ..arcToPoint(const Offset(20.759, 16.335),
          radius: const Radius.circular(1.78), clockwise: false)
      ..lineTo(19.533, 14.215),
    Path()
      ..moveTo(14, 16)
      ..lineTo(11, 19)
      ..lineTo(14, 22),
    Path()
      ..moveTo(8.293, 13.596)
      ..lineTo(7.196, 9.5)
      ..lineTo(3.1, 10.598),
    Path()
      ..moveTo(9.344, 5.811)
      ..lineTo(10.437, 3.919)
      ..arcToPoint(const Offset(11.985, 3), radius: const Radius.circular(1.83))
      ..arcToPoint(const Offset(13.531, 3.888),
          radius: const Radius.circular(1.78))
      ..lineTo(17.474, 10.731),
    Path()
      ..moveTo(13.378, 9.633)
      ..lineTo(17.474, 10.731)
      ..lineTo(18.571, 6.635),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrows cycle clockwise';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.1 * pulse);
    canvas.rotate(2.09 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
