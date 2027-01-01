import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StoneIcon extends DrawIconBase {
  const StoneIcon({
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
      ..moveTo(11.264, 2.205)
      ..arcToPoint(const Offset(6.42, 4.211),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(2.42, 12.211)
      ..arcToPoint(const Offset(3.779, 17.328),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(9.779, 21.328)
      ..arcToPoint(const Offset(14.217, 21.328),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(20.217, 17.328)
      ..arcToPoint(const Offset(21.793, 12.736),
          radius: const Radius.circular(4), clockwise: false)
      ..lineTo(19.793, 6.736)
      ..arcToPoint(const Offset(17.263, 4.206),
          radius: const Radius.circular(4), clockwise: false)
      ..close(),
    Path()
      ..moveTo(11.99, 22)
      ..lineTo(14, 12)
      ..lineTo(21.822, 15.184),
    Path()
      ..moveTo(14, 12)
      ..lineTo(8.47, 2.302),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Stone rocks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(0.06 * wave);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
