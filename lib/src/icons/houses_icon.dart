import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HousesIcon extends DrawIconBase {
  const HousesIcon({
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
      ..moveTo(12.681, 4.24)
      ..lineTo(13.515, 3.525)
      ..arcToPoint(const Offset(15.395, 3.525),
          radius: const Radius.circular(1.45))
      ..lineTo(20.485, 7.889)
      ..arcToPoint(const Offset(21, 9), radius: const Radius.circular(1.45))
      ..lineTo(21, 15.546)
      ..arcToPoint(const Offset(20, 16.927),
          radius: const Radius.circular(1.45)),
    Path()
      ..moveTo(15.485, 11.889)
      ..arcToPoint(const Offset(16, 13), radius: const Radius.circular(1.45))
      ..lineTo(16, 19.546)
      ..arcToPoint(const Offset(14.546, 21),
          radius: const Radius.circular(1.454))
      ..lineTo(4.364, 21)
      ..arcToPoint(const Offset(2.91, 19.546),
          radius: const Radius.circular(1.454))
      ..lineTo(2.91, 13)
      ..arcToPoint(const Offset(3.425, 11.889),
          radius: const Radius.circular(1.45))
      ..lineTo(8.515, 7.525)
      ..arcToPoint(const Offset(10.395, 7.525),
          radius: const Radius.circular(1.45))
      ..close(),
    Path()
      ..moveTo(7.41, 20.546)
      ..lineTo(7.41, 16.546)
      ..arcToPoint(const Offset(8.41, 15.546), radius: const Radius.circular(1))
      ..lineTo(10.41, 15.546)
      ..arcToPoint(const Offset(11.41, 16.546),
          radius: const Radius.circular(1))
      ..lineTo(11.41, 20.546),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Back house rises behind the front door';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, -1.3 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(1.3 * pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
