import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LambdaIcon extends DrawIconBase {
  const LambdaIcon({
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
      ..moveTo(11.38, 10)
      ..lineTo(5, 20),
    Path()
      ..moveTo(19, 18)
      ..arcToPoint(const Offset(17, 20), radius: const Radius.circular(2))
      ..cubicTo(12.13, 19.997, 11.948, 4, 7, 4)
      ..arcToPoint(const Offset(5, 6),
          radius: const Radius.circular(2), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Lambda leans to the right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    drawItalicPaths(canvas, paint, _paths, animationValue);
  }
}
