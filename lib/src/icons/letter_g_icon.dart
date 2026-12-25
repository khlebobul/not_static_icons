import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LetterGIcon extends DrawIconBase {
  const LetterGIcon({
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
      ..moveTo(19, 6.708)
      ..arcToPoint(const Offset(18.474, 17.834),
          radius: const Radius.circular(8), largeArc: true, clockwise: false)
      ..cubicTo(18.829, 17.501, 19, 17.023, 19, 16.535)
      ..lineTo(19, 13)
      ..arcToPoint(const Offset(18, 12),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(14, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter G tilts into italics';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    drawItalicPaths(canvas, paint, _paths, animationValue);
  }
}
