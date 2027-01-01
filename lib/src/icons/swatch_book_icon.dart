import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SwatchBookIcon extends DrawIconBase {
  const SwatchBookIcon({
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
      ..moveTo(11, 17)
      ..arcToPoint(const Offset(3, 17), radius: const Radius.circular(4))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(9, 3)
      ..arcToPoint(const Offset(11, 5), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(16.7, 13)
      ..lineTo(19, 13)
      ..arcToPoint(const Offset(21, 15), radius: const Radius.circular(2))
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(7, 21),
    Path()
      ..moveTo(7, 17)
      ..lineTo(7.01, 17),
    Path()
      ..moveTo(11, 8)
      ..lineTo(13.3, 5.7)
      ..arcToPoint(const Offset(16.704, 5.704),
          radius: const Radius.circular(2.4))
      ..lineTo(18.6, 7.6)
      ..arcToPoint(const Offset(18.626, 11.034),
          radius: const Radius.circular(2.4))
      ..lineTo(9.9, 19.8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Swatches fold together';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(3.0, 12.0);
    canvas.scale(1 - 0.2 * pulse, 1);
    canvas.translate(-3.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
