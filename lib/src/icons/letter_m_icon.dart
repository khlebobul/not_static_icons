import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LetterMIcon extends DrawIconBase {
  const LetterMIcon({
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
      ..moveTo(4, 20)
      ..lineTo(4, 4.253)
      ..arcToPoint(const Offset(4.454, 4.109),
          radius: const Radius.circular(0.25))
      ..lineTo(11.181, 13.576)
      ..arcToPoint(const Offset(12.811, 13.576),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(19.546, 4.108)
      ..arcToPoint(const Offset(20, 4.253), radius: const Radius.circular(0.25))
      ..lineTo(20, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter M tilts into italics';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    drawItalicPaths(canvas, paint, _paths, animationValue);
  }
}
