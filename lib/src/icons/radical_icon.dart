import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RadicalIcon extends DrawIconBase {
  const RadicalIcon({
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
      ..moveTo(3, 12)
      ..lineTo(6.28, 12)
      ..arcToPoint(const Offset(7.228, 12.684),
          radius: const Radius.circular(1))
      ..lineTo(9.526, 20.618)
      ..arcToPoint(const Offset(10.486, 20.574),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(13.82, 4.771)
      ..arcToPoint(const Offset(14.792, 4), radius: const Radius.circular(1))
      ..lineTo(21, 4),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Symbol leans forward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, 12);
    canvas.skew(-0.12 * pulse, 0);
    canvas.translate(0, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
