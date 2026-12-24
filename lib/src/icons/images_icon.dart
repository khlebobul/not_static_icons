import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ImagesIcon extends DrawIconBase {
  const ImagesIcon({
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
      ..moveTo(22, 11)
      ..lineTo(20.704, 9.704)
      ..arcToPoint(const Offset(17.296, 9.704),
          radius: const Radius.circular(2.4), clockwise: false)
      ..lineTo(11, 16),
    Path()
      ..moveTo(4, 8)
      ..arcToPoint(const Offset(2, 10),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 20)
      ..arcToPoint(const Offset(4, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(14, 22)
      ..arcToPoint(const Offset(16, 20),
          radius: const Radius.circular(2), clockwise: false),
    Path()..addOval(Rect.fromCircle(center: const Offset(13, 7), radius: 1)),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(8, 2, 14, 14), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Front photo slides over the stack';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(-1.5 * pulse, 1.5 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint..style = PaintingStyle.fill);
    paint.style = PaintingStyle.stroke;
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
