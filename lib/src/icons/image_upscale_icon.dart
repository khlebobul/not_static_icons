import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ImageUpscaleIcon extends DrawIconBase {
  const ImageUpscaleIcon({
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
      ..moveTo(16, 3)
      ..lineTo(21, 3)
      ..lineTo(21, 8),
    Path()
      ..moveTo(17, 21)
      ..lineTo(19, 21)
      ..arcToPoint(const Offset(21, 19),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(21, 12)
      ..lineTo(21, 15),
    Path()
      ..moveTo(21, 3)
      ..lineTo(16, 8),
    Path()
      ..moveTo(3, 7)
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2)),
    Path()
      ..moveTo(5, 21)
      ..lineTo(9.144, 16.856)
      ..arcToPoint(const Offset(10.856, 16.856),
          radius: const Radius.circular(1.21))
      ..lineTo(13, 19),
    Path()
      ..moveTo(9, 3)
      ..lineTo(12, 3),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 11, 10, 10), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Thumbnail expands toward the arrow';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(3, 21);
    canvas.scale(1 + 0.27 * pulse);
    canvas.translate(-3, -21);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.restore();
  }
}
