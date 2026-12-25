import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LetterWIcon extends DrawIconBase {
  const LetterWIcon({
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
      ..moveTo(21, 4)
      ..lineTo(16.206, 19.821)
      ..arcToPoint(const Offset(15.735, 19.842),
          radius: const Radius.circular(0.25))
      ..lineTo(12.232, 11.157)
      ..arcToPoint(const Offset(11.768, 11.157),
          radius: const Radius.circular(0.25), clockwise: false)
      ..lineTo(8.265, 19.842)
      ..arcToPoint(const Offset(7.795, 19.821),
          radius: const Radius.circular(0.25))
      ..lineTo(3, 4),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter W tilts into italics';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    drawItalicPaths(canvas, paint, _paths, animationValue);
  }
}
