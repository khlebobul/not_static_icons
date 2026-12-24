import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class IceCreamConeIcon extends DrawIconBase {
  const IceCreamConeIcon({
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
      ..moveTo(7, 11)
      ..lineTo(11.08, 21.35)
      ..arcToPoint(const Offset(12.92, 21.35),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(17, 11),
    Path()
      ..moveTo(17, 7)
      ..arcToPoint(const Offset(7, 7),
          radius: const Radius.circular(5), clockwise: false),
    Path()
      ..moveTo(17, 7)
      ..arcToPoint(const Offset(17, 11), radius: const Radius.circular(2))
      ..lineTo(7, 11)
      ..arcToPoint(const Offset(7, 7), radius: const Radius.circular(2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cone rocks from side to side';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 18);
    canvas.rotate(0.18 * wave);
    canvas.translate(-12, -18);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
