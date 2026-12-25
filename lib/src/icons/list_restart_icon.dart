import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListRestartIcon extends DrawIconBase {
  const ListRestartIcon({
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
      ..moveTo(21, 5)
      ..lineTo(3, 5),
    Path()
      ..moveTo(7, 12)
      ..lineTo(3, 12),
    Path()
      ..moveTo(7, 19)
      ..lineTo(3, 19),
    Path()
      ..moveTo(12, 18)
      ..arcToPoint(const Offset(21, 15),
          radius: const Radius.circular(5), clockwise: false)
      ..arcToPoint(const Offset(16.5, 10.5),
          radius: const Radius.circular(4.5), clockwise: false)
      ..cubicTo(15.17, 10.5, 13.96, 11.04, 13.09, 11.91)
      ..lineTo(11, 14),
    Path()
      ..moveTo(11, 10)
      ..lineTo(11, 14)
      ..lineTo(15, 14),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Restart arrow swings back';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(16, 15);
    canvas.rotate(-1.2 * pulse);
    canvas.translate(-16, -15);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
