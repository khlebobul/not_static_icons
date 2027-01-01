import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class StarOffIcon extends DrawIconBase {
  const StarOffIcon({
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
      ..moveTo(10.344, 4.688)
      ..lineTo(11.525, 2.295)
      ..arcToPoint(const Offset(12.475, 2.295),
          radius: const Radius.circular(0.53))
      ..lineTo(14.785, 6.974)
      ..arcToPoint(const Offset(16.38, 8.134),
          radius: const Radius.circular(2.12), clockwise: false)
      ..lineTo(21.546, 8.89)
      ..arcToPoint(const Offset(21.84, 9.794),
          radius: const Radius.circular(0.53))
      ..lineTo(18.603, 12.946),
    Path()
      ..moveTo(17.945, 17.945)
      ..lineTo(18.375, 20.45)
      ..arcToPoint(const Offset(17.604, 21.01),
          radius: const Radius.circular(0.53))
      ..lineTo(12.986, 18.582)
      ..arcToPoint(const Offset(11.013, 18.582),
          radius: const Radius.circular(2.12), clockwise: false)
      ..lineTo(6.396, 21.01)
      ..arcToPoint(const Offset(5.626, 20.45),
          radius: const Radius.circular(0.53))
      ..lineTo(6.507, 15.311)
      ..arcToPoint(const Offset(5.896, 13.432),
          radius: const Radius.circular(2.12), clockwise: false)
      ..lineTo(2.16, 9.795)
      ..arcToPoint(const Offset(2.454, 8.889),
          radius: const Radius.circular(0.53))
      ..lineTo(7.619, 8.134)
      ..arcToPoint(const Offset(8.019, 8.035),
          radius: const Radius.circular(8), clockwise: false),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
