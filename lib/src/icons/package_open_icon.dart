import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PackageOpenIcon extends DrawIconBase {
  const PackageOpenIcon({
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
      ..moveTo(12, 22)
      ..lineTo(12, 13),
    Path()
      ..moveTo(15.17, 2.21)
      ..arcToPoint(const Offset(16.8, 2.21),
          radius: const Radius.circular(1.67))
      ..lineTo(21, 4.57)
      ..arcToPoint(const Offset(21, 7.93), radius: const Radius.circular(1.93))
      ..lineTo(8.82, 14.79)
      ..arcToPoint(const Offset(7.18, 14.79),
          radius: const Radius.circular(1.66))
      ..lineTo(3, 12.43)
      ..arcToPoint(const Offset(3, 9.07), radius: const Radius.circular(1.93))
      ..close(),
    Path()
      ..moveTo(20, 13)
      ..lineTo(20, 16.87)
      ..arcToPoint(const Offset(18.89, 18.7),
          radius: const Radius.circular(2.06))
      ..lineTo(12.89, 21.78)
      ..arcToPoint(const Offset(11.11, 21.78),
          radius: const Radius.circular(1.93))
      ..lineTo(5.11, 18.7)
      ..arcToPoint(const Offset(4, 16.87), radius: const Radius.circular(2.06))
      ..lineTo(4, 13),
    Path()
      ..moveTo(21, 12.43)
      ..arcToPoint(const Offset(21, 9.07),
          radius: const Radius.circular(1.93), clockwise: false)
      ..lineTo(8.83, 2.2)
      ..arcToPoint(const Offset(7.2, 2.2),
          radius: const Radius.circular(1.64), clockwise: false)
      ..lineTo(3, 4.57)
      ..arcToPoint(const Offset(3, 7.93),
          radius: const Radius.circular(1.93), clockwise: false)
      ..lineTo(15.18, 14.79)
      ..arcToPoint(const Offset(16.81, 14.79),
          radius: const Radius.circular(1.64), clockwise: false)
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Flaps lift';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -0.5 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
