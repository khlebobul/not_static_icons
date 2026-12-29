import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MapPinPenIcon extends DrawIconBase {
  const MapPinPenIcon({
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
      ..moveTo(17.97, 9.304)
      ..arcToPoint(const Offset(2, 10),
          radius: const Radius.circular(8), clockwise: false)
      ..cubicTo(2, 14.69, 6.887, 19.562, 9.022, 21.468),
    Path()
      ..moveTo(21.378, 16.626)
      ..arcToPoint(const Offset(18.374, 13.622),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(14.364, 17.634)
      ..arcToPoint(const Offset(13.858, 18.488),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(13.021, 21.358)
      ..arcToPoint(const Offset(13.641, 21.978),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(16.511, 21.141)
      ..arcToPoint(const Offset(17.365, 20.635),
          radius: const Radius.circular(2), clockwise: false)
      ..close(),
    Path()..addOval(Rect.fromCircle(center: const Offset(10, 10), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pen makes a short stroke';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(-1.4 * pulse, -0.7 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
