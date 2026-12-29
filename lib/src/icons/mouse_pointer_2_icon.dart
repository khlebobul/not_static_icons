import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MousePointer2Icon extends DrawIconBase {
  const MousePointer2Icon({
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
      ..moveTo(13.97, 15.76)
      ..arcToPoint(const Offset(15.77, 13.96), radius: const Radius.circular(3))
      ..lineTo(21.48, 11.88)
      ..arcToPoint(const Offset(21.38, 10.08),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(4.38, 3.08)
      ..arcToPoint(const Offset(3.08, 4.38),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(10.08, 21.38)
      ..arcToPoint(const Offset(11.94, 21.34),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pointer moves toward its tip';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(-1.3 * pulse, -1.3 * pulse);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
