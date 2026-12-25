import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LetterZIcon extends DrawIconBase {
  const LetterZIcon({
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
      ..lineTo(17.5, 4)
      ..arcToPoint(const Offset(17.887, 4.817),
          radius: const Radius.circular(0.5))
      ..lineTo(6.114, 19.183)
      ..arcToPoint(const Offset(6.501, 20),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(18, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter Z tilts into italics';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    drawItalicPaths(canvas, paint, _paths, animationValue);
  }
}
