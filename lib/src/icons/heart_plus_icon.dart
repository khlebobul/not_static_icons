import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HeartPlusIcon extends DrawIconBase {
  const HeartPlusIcon({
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
      ..moveTo(14.479, 19.374)
      ..lineTo(13.508, 20.313)
      ..arcToPoint(const Offset(10.508, 20.332),
          radius: const Radius.circular(2))
      ..lineTo(5, 15)
      ..cubicTo(3.5, 13.5, 2, 11.8, 2, 9.5)
      ..arcToPoint(const Offset(11.591, 5.824),
          radius: const Radius.circular(5.5))
      ..arcToPoint(const Offset(12.409, 5.824),
          radius: const Radius.circular(0.56), clockwise: false)
      ..arcToPoint(const Offset(22, 9.5), radius: const Radius.circular(5.49))
      ..arcToPoint(const Offset(21.781, 10.99),
          radius: const Radius.circular(5.2)),
    Path()
      ..moveTo(15, 15)
      ..lineTo(21, 15),
    Path()
      ..moveTo(18, 12)
      ..lineTo(18, 18),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus turns inside the opening';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(18, 15);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-18, -15);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
