import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HeaterIcon extends DrawIconBase {
  const HeaterIcon({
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
      ..moveTo(11, 8)
      ..cubicTo(13, 5, 9, 5, 11, 2),
    Path()
      ..moveTo(15.5, 8)
      ..cubicTo(17.5, 5, 13.5, 5, 15.5, 2),
    Path()
      ..moveTo(6, 10)
      ..lineTo(6.01, 10),
    Path()
      ..moveTo(6, 14)
      ..lineTo(6.01, 14),
    Path()
      ..moveTo(10, 16)
      ..lineTo(10, 12),
    Path()
      ..moveTo(14, 16)
      ..lineTo(14, 12),
    Path()
      ..moveTo(18, 16)
      ..lineTo(18, 12),
    Path()
      ..moveTo(20, 6)
      ..arcToPoint(const Offset(22, 8), radius: const Radius.circular(2))
      ..lineTo(22, 18)
      ..arcToPoint(const Offset(20, 20), radius: const Radius.circular(2))
      ..lineTo(4, 20)
      ..arcToPoint(const Offset(2, 18), radius: const Radius.circular(2))
      ..lineTo(2, 8)
      ..arcToPoint(const Offset(4, 6), radius: const Radius.circular(2))
      ..lineTo(7, 6),
    Path()
      ..moveTo(5, 20)
      ..lineTo(5, 22),
    Path()
      ..moveTo(19, 20)
      ..lineTo(19, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Heat waves sway above the vents';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.save();
    canvas.translate(1.1 * wave, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(-.8 * wave, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
