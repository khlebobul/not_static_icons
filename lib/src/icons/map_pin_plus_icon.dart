import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MapPinPlusIcon extends DrawIconBase {
  const MapPinPlusIcon({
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
      ..moveTo(19.914, 11.105)
      ..arcToPoint(const Offset(20, 10),
          radius: const Radius.circular(7), clockwise: false)
      ..arcToPoint(const Offset(4, 10),
          radius: const Radius.circular(8), clockwise: false)
      ..cubicTo(4, 14.993, 9.539, 20.193, 11.399, 21.799)
      ..arcToPoint(const Offset(12.601, 21.799),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(13.425, 21.061),
          radius: const Radius.circular(32), clockwise: false),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 10), radius: 3)),
    Path()
      ..moveTo(16, 18)
      ..lineTo(22, 18),
    Path()
      ..moveTo(19, 15)
      ..lineTo(19, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus turns through a quarter turn';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(19, 18);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-19, -18);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
