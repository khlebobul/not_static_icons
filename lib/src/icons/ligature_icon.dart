import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LigatureIcon extends DrawIconBase {
  const LigatureIcon({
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
      ..moveTo(14, 12)
      ..lineTo(16, 12)
      ..lineTo(16, 20),
    Path()
      ..moveTo(14, 20)
      ..lineTo(18, 20),
    Path()
      ..moveTo(6, 12)
      ..lineTo(10, 12),
    Path()
      ..moveTo(6, 20)
      ..lineTo(10, 20),
    Path()
      ..moveTo(8, 20)
      ..lineTo(8, 8)
      ..arcToPoint(const Offset(15.464, 6), radius: const Radius.circular(4)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Joined letters lean into italics';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    drawItalicPaths(canvas, paint, _paths, animationValue);
  }
}
