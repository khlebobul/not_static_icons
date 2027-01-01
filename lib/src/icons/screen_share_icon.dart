import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ScreenShareIcon extends DrawIconBase {
  const ScreenShareIcon({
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
      ..moveTo(13, 3)
      ..lineTo(4, 3)
      ..arcToPoint(const Offset(2, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 15)
      ..arcToPoint(const Offset(4, 17),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 17)
      ..arcToPoint(const Offset(22, 15),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 12),
    Path()
      ..moveTo(8, 21)
      ..lineTo(16, 21),
    Path()
      ..moveTo(12, 17)
      ..lineTo(12, 21),
    Path()
      ..moveTo(17, 8)
      ..lineTo(22, 3),
    Path()
      ..moveTo(17, 3)
      ..lineTo(22, 3)
      ..lineTo(22, 8),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Share arrow lifts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0.5 * pulse, -0.5 * pulse);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
