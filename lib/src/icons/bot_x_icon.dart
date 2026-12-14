import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BotXIcon extends DrawIconBase {
  const BotXIcon({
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
      ..lineTo(12, 4)
      ..lineTo(8, 4),
    Path()
      ..moveTo(15, 13)
      ..lineTo(15, 14.5),
    Path()
      ..moveTo(18, 17)
      ..lineTo(22, 21),
    Path()
      ..moveTo(2, 14)
      ..lineTo(4, 14),
    Path()
      ..moveTo(20, 13.5)
      ..lineTo(20, 10)
      ..arcToPoint(const Offset(18, 8),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6, 8)
      ..arcToPoint(const Offset(4, 10),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 18)
      ..arcToPoint(const Offset(6, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(14, 20),
    Path()
      ..moveTo(22, 17)
      ..lineTo(18, 21),
    Path()
      ..moveTo(9, 13)
      ..lineTo(9, 15),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cross tilts and returns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(20, 19);
    canvas.rotate(pulse * 0.24);
    canvas.translate(-20, -19);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
