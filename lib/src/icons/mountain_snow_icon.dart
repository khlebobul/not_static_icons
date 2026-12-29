import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MountainSnowIcon extends DrawIconBase {
  const MountainSnowIcon({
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
      ..moveTo(4.557, 12.585)
      ..lineTo(7.718, 15.685)
      ..arcToPoint(const Offset(9.193, 15.603),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11.028, 13.355)
      ..arcToPoint(const Offset(12.518, 13.287),
          radius: const Radius.circular(1))
      ..lineTo(13.925, 14.725)
      ..arcToPoint(const Offset(15.272, 14.801),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(19.093, 11.687),
    Path()
      ..moveTo(9.895, 2.553)
      ..arcToPoint(const Offset(8.118, 2.532),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(8.058, 2.667)
      ..lineTo(2.058, 19.667)
      ..arcToPoint(const Offset(3.001, 21),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(21.001, 21)
      ..arcToPoint(const Offset(21.942, 19.664),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16.942, 5.664)
      ..arcToPoint(const Offset(15.225, 5.368),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(14.017, 7.361)
      ..arcToPoint(const Offset(12.265, 7.294),
          radius: const Radius.circular(1))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Snow line retreats toward the summit';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(10, 3);
    canvas.scale(1 - 0.18 * pulse);
    canvas.translate(-10, -3);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
