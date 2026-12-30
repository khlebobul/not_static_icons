import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Plug2Icon extends DrawIconBase {
  const Plug2Icon({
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
      ..moveTo(9, 2)
      ..lineTo(9, 8),
    Path()
      ..moveTo(15, 2)
      ..lineTo(15, 8),
    Path()
      ..moveTo(12, 17)
      ..lineTo(12, 22),
    Path()
      ..moveTo(5, 8)
      ..lineTo(19, 8),
    Path()
      ..moveTo(6, 11)
      ..lineTo(6, 8)
      ..lineTo(18, 8)
      ..lineTo(18, 11)
      ..arcToPoint(const Offset(6, 11),
          radius: const Radius.circular(6), largeArc: true),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Prongs retract';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(12, 8);
    canvas.scale(1, 1 - 0.4 * pulse);
    canvas.translate(-12, -8);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
