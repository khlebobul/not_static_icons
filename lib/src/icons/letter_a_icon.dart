import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LetterAIcon extends DrawIconBase {
  const LetterAIcon({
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
      ..moveTo(17.117, 14)
      ..lineTo(6.883, 14),
    Path()
      ..moveTo(4, 20)
      ..lineTo(11.55, 4.288)
      ..arcToPoint(const Offset(12.45, 4.288),
          radius: const Radius.circular(0.5))
      ..lineTo(20, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter A tilts into italics';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    drawItalicPaths(canvas, paint, _paths, animationValue);
  }
}
