import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ClockXIcon extends DrawIconBase {
  const ClockXIcon({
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
      ..moveTo(12, 6)
      ..lineTo(12, 12)
      ..lineTo(15.034, 13.517),
    Path()
      ..moveTo(13, 21.95)
      ..arcToPoint(const Offset(21.95, 13),
          radius: const Radius.circular(10), largeArc: true),
    Path()
      ..moveTo(17, 17)
      ..lineTo(22, 22),
    Path()
      ..moveTo(22, 17)
      ..lineTo(17, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Hands turn before time runs out';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(1.3 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
