import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SmartphoneNfcIcon extends DrawIconBase {
  const SmartphoneNfcIcon({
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
          const Rect.fromLTWH(2, 6, 7, 12), const Radius.circular(2))),
    Path()
      ..moveTo(13, 8.32)
      ..arcToPoint(const Offset(13, 15.68),
          radius: const Radius.circular(7.43)),
    Path()
      ..moveTo(16.46, 6.21)
      ..arcToPoint(const Offset(16.46, 17.79),
          radius: const Radius.circular(11.76)),
    Path()
      ..moveTo(19.91, 4.1)
      ..arcToPoint(const Offset(19.92, 19.9),
          radius: const Radius.circular(15.91)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Waves contract';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(11.0, 12.0);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-11.0, -12.0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
