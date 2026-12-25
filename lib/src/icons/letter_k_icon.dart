import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LetterKIcon extends DrawIconBase {
  const LetterKIcon({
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
      ..moveTo(17, 4)
      ..lineTo(6, 15),
    Path()
      ..moveTo(6, 20)
      ..lineTo(6, 4),
    Path()
      ..moveTo(9, 12)
      ..lineTo(17, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter K tilts into italics';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    drawItalicPaths(canvas, paint, _paths, animationValue);
  }
}
