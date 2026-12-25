import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LetterEIcon extends DrawIconBase {
  const LetterEIcon({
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
      ..moveTo(18, 4)
      ..lineTo(7, 4)
      ..arcToPoint(const Offset(6, 5),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(6, 19)
      ..arcToPoint(const Offset(7, 20),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(18, 20),
    Path()
      ..moveTo(6, 12)
      ..lineTo(14, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter E tilts into italics';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    drawItalicPaths(canvas, paint, _paths, animationValue);
  }
}
