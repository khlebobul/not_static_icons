import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PictureInPicture2Icon extends DrawIconBase {
  const PictureInPicture2Icon({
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
      ..moveTo(21, 9)
      ..lineTo(21, 6)
      ..arcToPoint(const Offset(19, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(2, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 16)
      ..cubicTo(2, 17.1, 2.9, 18, 4, 18)
      ..lineTo(8, 18),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(12, 13, 10, 7), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Inset shrinks';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(22, 20);
    canvas.scale(1 - 0.26 * pulse);
    canvas.translate(-22, -20);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
