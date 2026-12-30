import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PictureInPictureIcon extends DrawIconBase {
  const PictureInPictureIcon({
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
      ..moveTo(2, 10)
      ..lineTo(8, 10)
      ..lineTo(8, 4),
    Path()
      ..moveTo(2, 4)
      ..lineTo(8, 10),
    Path()
      ..moveTo(21, 10)
      ..lineTo(21, 7)
      ..arcToPoint(const Offset(19, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12, 5),
    Path()
      ..moveTo(3, 14)
      ..lineTo(3, 16)
      ..arcToPoint(const Offset(5, 18),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8, 18),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(12, 14, 10, 7), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow points toward inset';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(1.5 * pulse, 1.5 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
