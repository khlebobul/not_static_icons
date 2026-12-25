import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LetterBIcon extends DrawIconBase {
  const LetterBIcon({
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
      ..moveTo(6, 12)
      ..lineTo(15, 12)
      ..arcToPoint(const Offset(15, 20), radius: const Radius.circular(4))
      ..lineTo(7, 20)
      ..arcToPoint(const Offset(6, 19), radius: const Radius.circular(1))
      ..lineTo(6, 5)
      ..arcToPoint(const Offset(7, 4), radius: const Radius.circular(1))
      ..lineTo(14, 4)
      ..arcToPoint(const Offset(14, 12), radius: const Radius.circular(4)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter B tilts into italics';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    drawItalicPaths(canvas, paint, _paths, animationValue);
  }
}
