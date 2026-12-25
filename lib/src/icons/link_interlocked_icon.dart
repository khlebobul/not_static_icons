import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LinkInterlockedIcon extends DrawIconBase {
  const LinkInterlockedIcon({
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
      ..moveTo(10, 13)
      ..arcToPoint(const Offset(17.54, 13.54),
          radius: const Radius.circular(5), clockwise: false)
      ..lineTo(19.54, 11.54)
      ..arcToPoint(const Offset(12.47, 4.47),
          radius: const Radius.circular(5), clockwise: false)
      ..lineTo(11.75, 5.18),
    Path()
      ..moveTo(14, 11)
      ..arcToPoint(const Offset(6.46, 10.46),
          radius: const Radius.circular(5), clockwise: false)
      ..lineTo(4.46, 12.46)
      ..arcToPoint(const Offset(11.53, 19.53),
          radius: const Radius.circular(5), clockwise: false)
      ..lineTo(12.24, 18.82),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Chain rocks at the joint';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.24 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
