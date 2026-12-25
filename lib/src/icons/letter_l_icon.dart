import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LetterLIcon extends DrawIconBase {
  const LetterLIcon({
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
      ..moveTo(6, 4)
      ..lineTo(6, 19)
      ..arcToPoint(const Offset(7, 20),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(18, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter L tilts into italics';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    drawItalicPaths(canvas, paint, _paths, animationValue);
  }
}
