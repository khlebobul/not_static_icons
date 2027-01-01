import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SunsetIcon extends DrawIconBase {
  const SunsetIcon({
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
      ..moveTo(12, 9)
      ..lineTo(12, 3),
    Path()
      ..moveTo(15, 6)
      ..lineTo(12, 9)
      ..lineTo(9, 6),
    Path()
      ..moveTo(16, 17)
      ..arcToPoint(const Offset(8, 17),
          radius: const Radius.circular(4), clockwise: false),
    Path()
      ..moveTo(19.07, 9.93)
      ..lineTo(17.66, 11.34),
    Path()
      ..moveTo(2, 17)
      ..lineTo(4, 17),
    Path()
      ..moveTo(20, 17)
      ..lineTo(22, 17),
    Path()
      ..moveTo(22, 21)
      ..lineTo(2, 21),
    Path()
      ..moveTo(4.93, 9.93)
      ..lineTo(6.34, 11.34),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow descends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.save();
    canvas.translate(0, 2.0 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
