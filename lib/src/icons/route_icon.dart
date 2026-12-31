import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RouteIcon extends DrawIconBase {
  const RouteIcon({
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
      ..moveTo(9, 5)
      ..lineTo(17.5, 5)
      ..arcToPoint(const Offset(17.5, 12), radius: const Radius.circular(1))
      ..lineTo(6.5, 12)
      ..arcToPoint(const Offset(6.5, 19),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(15, 19),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 19), radius: 3)),
    Path()..addOval(Rect.fromCircle(center: const Offset(6, 5), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Destination pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(18, 19);
    canvas.scale(1 - 0.3 * pulse);
    canvas.translate(-18, -19);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
