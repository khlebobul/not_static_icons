import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LetterDIcon extends DrawIconBase {
  const LetterDIcon({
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
      ..moveTo(11, 4)
      ..arcToPoint(const Offset(11, 20), radius: const Radius.circular(8))
      ..lineTo(6.406, 20)
      ..arcToPoint(const Offset(6, 19.594),
          radius: const Radius.circular(0.406))
      ..lineTo(6, 4.406)
      ..arcToPoint(const Offset(6.406, 4), radius: const Radius.circular(0.406))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter D tilts into italics';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    drawItalicPaths(canvas, paint, _paths, animationValue);
  }
}
