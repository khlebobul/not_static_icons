import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LetterRIcon extends DrawIconBase {
  const LetterRIcon({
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
      ..moveTo(10, 12)
      ..lineTo(18, 20),
    Path()
      ..moveTo(6, 12)
      ..lineTo(14, 12)
      ..arcToPoint(const Offset(14, 4),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(7, 4)
      ..arcToPoint(const Offset(6, 5),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter R tilts into italics';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    drawItalicPaths(canvas, paint, _paths, animationValue);
  }
}
