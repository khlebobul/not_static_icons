import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LibraryBigIcon extends DrawIconBase {
  const LibraryBigIcon({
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
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 8, 18), const Radius.circular(1))),
    Path()
      ..moveTo(7, 3)
      ..lineTo(7, 21),
    Path()
      ..moveTo(20.4, 18.9)
      ..cubicTo(20.6, 19.4, 20.3, 20, 19.8, 20.2)
      ..lineTo(17.9, 20.9)
      ..cubicTo(17.4, 21.1, 16.8, 20.8, 16.6, 20.3)
      ..lineTo(11.1, 5.1)
      ..cubicTo(10.9, 4.6, 11.2, 4, 11.7, 3.8)
      ..lineTo(13.6, 3.1)
      ..cubicTo(14.1, 2.9, 14.7, 3.2, 14.9, 3.7)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Leaning book tips away from the shelf';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(13, 3);
    canvas.rotate(-0.13 * pulse);
    canvas.translate(-13, -3);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
