import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MoundShovelIcon extends DrawIconBase {
  const MoundShovelIcon({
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
      ..moveTo(16, 16)
      ..lineTo(17.553, 12.894)
      ..arcToPoint(const Offset(17.106, 11.553),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(14.894, 10.447)
      ..arcToPoint(const Offset(13.553, 10.894),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(12.36, 13.281),
    Path()
      ..moveTo(20, 3)
      ..lineTo(16, 11),
    Path()
      ..moveTo(21, 21)
      ..arcToPoint(const Offset(21.599, 19.199),
          radius: const Radius.circular(1), clockwise: false)
      ..cubicTo(20.266, 18.201, 20.607, 14.989, 18, 15)
      ..cubicTo(16.729, 15.006, 16.5, 16, 16, 16)
      ..cubicTo(13.5, 16, 12.791, 12, 9.5, 12)
      ..cubicTo(4.394, 12, 5.5, 17.107, 2.441, 19.17)
      ..arcToPoint(const Offset(3, 21),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(22, 4)
      ..lineTo(18, 2),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Shovel digs into the mound';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(-1 * pulse, 2 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
