import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HouseCogIcon extends DrawIconBase {
  const HouseCogIcon({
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
      ..moveTo(10.584, 21)
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 10)
      ..arcToPoint(const Offset(3.709, 8.473), radius: const Radius.circular(2))
      ..lineTo(10.709, 2.473)
      ..arcToPoint(const Offset(13.291, 2.473),
          radius: const Radius.circular(2))
      ..lineTo(20.291, 8.473)
      ..arcToPoint(const Offset(21, 10.001), radius: const Radius.circular(2))
      ..lineTo(21, 10.584),
    Path()
      ..moveTo(14, 12)
      ..lineTo(10, 12)
      ..arcToPoint(const Offset(9, 13),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9, 21),
    Path()
      ..moveTo(14.305, 19.53)
      ..lineTo(15.228, 19.148),
    Path()
      ..moveTo(15.229, 16.852)
      ..lineTo(14.305, 16.469),
    Path()
      ..moveTo(16.852, 15.228)
      ..lineTo(16.469, 14.305),
    Path()
      ..moveTo(16.852, 20.773)
      ..lineTo(16.469, 21.697),
    Path()
      ..moveTo(19.148, 15.228)
      ..lineTo(19.531, 14.305),
    Path()
      ..moveTo(19.53, 21.697)
      ..lineTo(19.148, 20.773),
    Path()
      ..moveTo(20.773, 16.852)
      ..lineTo(21.695, 16.469),
    Path()
      ..moveTo(20.773, 19.148)
      ..lineTo(21.695, 19.531),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 18), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Gear spins around its hub';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(18, 18);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-18, -18);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.drawPath(_paths[10], paint);
    canvas.restore();
  }
}
