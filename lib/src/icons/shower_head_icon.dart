import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShowerHeadIcon extends DrawIconBase {
  const ShowerHeadIcon({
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
      ..moveTo(4, 4)
      ..lineTo(6.5, 6.5),
    Path()
      ..moveTo(13.5, 6.5)
      ..arcToPoint(const Offset(6.5, 13.5),
          radius: const Radius.circular(4.95), clockwise: false),
    Path()
      ..moveTo(15, 5)
      ..lineTo(5, 15),
    Path()
      ..moveTo(14, 17)
      ..lineTo(14, 17.01),
    Path()
      ..moveTo(10, 16)
      ..lineTo(10, 16.01),
    Path()
      ..moveTo(13, 13)
      ..lineTo(13, 13.01),
    Path()
      ..moveTo(16, 10)
      ..lineTo(16, 10.01),
    Path()
      ..moveTo(11, 20)
      ..lineTo(11, 20.01),
    Path()
      ..moveTo(17, 14)
      ..lineTo(17, 14.01),
    Path()
      ..moveTo(20, 11)
      ..lineTo(20, 11.01),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Drops fall';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 2.0 * pulse);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.restore();
  }
}
