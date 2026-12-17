import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BalconyIcon extends DrawIconBase {
  const BalconyIcon({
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
      ..moveTo(12, 8)
      ..lineTo(12, 22),
    Path()
      ..moveTo(16, 15)
      ..lineTo(16, 22),
    Path()
      ..moveTo(18, 15)
      ..lineTo(18, 8)
      ..arcToPoint(const Offset(6, 8),
          radius: const Radius.circular(6), clockwise: false)
      ..lineTo(18, 8),
    Path()
      ..moveTo(20, 15)
      ..lineTo(20, 20)
      ..arcToPoint(const Offset(18, 22), radius: const Radius.circular(2))
      ..lineTo(6, 22)
      ..arcToPoint(const Offset(4, 20), radius: const Radius.circular(2))
      ..lineTo(4, 15),
    Path()
      ..moveTo(3, 15)
      ..lineTo(21, 15),
    Path()
      ..moveTo(6, 8)
      ..lineTo(6, 15),
    Path()
      ..moveTo(8, 15)
      ..lineTo(8, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Railing bars slide apart';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(1.8 * pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(-1.8 * pulse, 0);
    canvas.drawPath(_paths[6], paint);
    canvas.restore();
  }
}
