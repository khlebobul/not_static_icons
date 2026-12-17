import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HatGlassesIcon extends DrawIconBase {
  const HatGlassesIcon({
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
      ..moveTo(14, 18)
      ..arcToPoint(const Offset(10, 18),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(19, 11)
      ..lineTo(16.89, 4.343)
      ..arcToPoint(const Offset(14.138, 3.195),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12.862, 3.805)
      ..arcToPoint(const Offset(12, 4), radius: const Radius.circular(2))
      ..lineTo(8.5, 4)
      ..arcToPoint(const Offset(6.575, 5.456),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(5, 11),
    Path()
      ..moveTo(2, 11)
      ..lineTo(22, 11),
    Path()..addOval(Rect.fromCircle(center: const Offset(17, 18), radius: 3)),
    Path()..addOval(Rect.fromCircle(center: const Offset(7, 18), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Hat tips above the glasses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 11);
    canvas.rotate(.16 * wave);
    canvas.translate(-12, -11);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
