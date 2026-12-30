import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PaperclipIcon extends DrawIconBase {
  const PaperclipIcon({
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
      ..moveTo(16, 6)
      ..lineTo(7.586, 14.586)
      ..arcToPoint(const Offset(10.415, 17.415),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18.829, 8.829)
      ..arcToPoint(const Offset(13.172, 3.172),
          radius: const Radius.circular(4), largeArc: true, clockwise: false)
      ..lineTo(4.793, 11.723)
      ..arcToPoint(const Offset(13.278, 20.208),
          radius: const Radius.circular(6), largeArc: true, clockwise: false)
      ..lineTo(21.657, 11.657),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Clip swings';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.1 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
