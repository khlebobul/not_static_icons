import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MapPinHouseIcon extends DrawIconBase {
  const MapPinHouseIcon({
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
      ..moveTo(15, 22)
      ..arcToPoint(const Offset(14, 21), radius: const Radius.circular(1))
      ..lineTo(14, 17)
      ..arcToPoint(const Offset(14.445, 16.168),
          radius: const Radius.circular(1))
      ..lineTo(17.445, 14.168)
      ..arcToPoint(const Offset(18.555, 14.168),
          radius: const Radius.circular(1))
      ..lineTo(21.555, 16.168)
      ..arcToPoint(const Offset(22, 17), radius: const Radius.circular(1))
      ..lineTo(22, 21)
      ..arcToPoint(const Offset(21, 22), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(18, 10)
      ..arcToPoint(const Offset(2, 10),
          radius: const Radius.circular(8), clockwise: false)
      ..cubicTo(2, 14.993, 7.539, 20.193, 9.399, 21.799)
      ..arcToPoint(const Offset(10, 21.999),
          radius: const Radius.circular(1), clockwise: false),
    Path()
      ..moveTo(18, 22)
      ..lineTo(18, 19),
    Path()..addOval(Rect.fromCircle(center: const Offset(10, 10), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'House lifts beside the pin';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, -1.5 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
