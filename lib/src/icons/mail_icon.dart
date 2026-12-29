import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MailIcon extends DrawIconBase {
  const MailIcon({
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

  static Path _flap(double y) => Path()
    ..moveTo(22, 7)
    ..lineTo(13.009, y)
    ..arcToPoint(Offset(11, y), radius: const Radius.circular(2))
    ..lineTo(2, 7);

  static final _paths = <Path>[
    _flap(12.727),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 4, 20, 16), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Envelope flap lifts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_flap(12.727 - 3.5 * pulse), paint);
  }
}
