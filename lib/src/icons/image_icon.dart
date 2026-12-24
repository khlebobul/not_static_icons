import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ImageIcon extends DrawIconBase {
  const ImageIcon({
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
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
    Path()..addOval(Rect.fromCircle(center: const Offset(9, 9), radius: 2)),
    Path()
      ..moveTo(21, 15)
      ..lineTo(17.914, 11.914)
      ..arcToPoint(const Offset(15.086, 11.914),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Sun rises over the mountain';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -2 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
