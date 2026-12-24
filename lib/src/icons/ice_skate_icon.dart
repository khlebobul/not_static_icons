import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class IceSkateIcon extends DrawIconBase {
  const IceSkateIcon({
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
      ..moveTo(12, 3)
      ..lineTo(6.45, 4.585)
      ..arcToPoint(const Offset(5, 6.51),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 16)
      ..arcToPoint(const Offset(7, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(17, 18)
      ..arcToPoint(const Offset(19, 16),
          radius: const Radius.circular(2), clockwise: false)
      ..arcToPoint(const Offset(17.2, 13.2),
          radius: const Radius.circular(3), clockwise: false)
      ..lineTo(12, 11)
      ..lineTo(9, 12),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 11),
    Path()
      ..moveTo(12, 7)
      ..lineTo(9, 8),
    Path()
      ..moveTo(16, 18)
      ..lineTo(16, 22),
    Path()
      ..moveTo(3, 22)
      ..lineTo(17, 22)
      ..cubicTo(19.1, 22, 20.9, 20.9, 22, 19.3),
    Path()
      ..moveTo(8, 18)
      ..lineTo(8, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Skate glides across the ice';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(-1.3 * pulse, 0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
