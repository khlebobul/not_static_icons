import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MapPinnedIcon extends DrawIconBase {
  const MapPinnedIcon({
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
      ..moveTo(18, 8)
      ..cubicTo(18, 11.613, 14.131, 15.429, 12.607, 16.795)
      ..arcToPoint(const Offset(11.393, 16.795),
          radius: const Radius.circular(1))
      ..cubicTo(9.87, 15.429, 6, 11.613, 6, 8)
      ..arcToPoint(const Offset(18, 8), radius: const Radius.circular(6)),
    Path()
      ..moveTo(4.474, 15)
      ..lineTo(4.277, 15)
      ..arcToPoint(const Offset(3.308, 15.753),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(2.211, 20.103)
      ..arcToPoint(const Offset(3.655, 22.001),
          radius: const Radius.circular(1.5), clockwise: false)
      ..lineTo(20.344, 22)
      ..arcToPoint(const Offset(21.79, 20.103),
          radius: const Radius.circular(1.5), clockwise: false)
      ..lineTo(20.692, 15.753)
      ..arcToPoint(const Offset(19.723, 15),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(19.526, 15),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 8), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pin drops onto the map';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, 2 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
