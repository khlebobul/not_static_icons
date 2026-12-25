import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LetterVIcon extends DrawIconBase {
  const LetterVIcon({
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
      ..lineTo(11.765, 19.835)
      ..arcToPoint(const Offset(12.235, 19.835),
          radius: const Radius.circular(0.25), clockwise: false)
      ..lineTo(18, 4),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Letter V tilts into italics';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    drawItalicPaths(canvas, paint, _paths, animationValue);
  }
}
