import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class AppWindowPlusIcon extends DrawIconBase {
  const AppWindowPlusIcon({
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
      ..moveTo(14, 4)
      ..lineTo(14, 8),
    Path()
      ..moveTo(16, 17)
      ..lineTo(22, 17),
    Path()
      ..moveTo(18, 4)
      ..lineTo(18, 8),
    Path()
      ..moveTo(19, 14)
      ..lineTo(19, 20),
    Path()
      ..moveTo(2, 8)
      ..lineTo(22, 8),
    Path()
      ..moveTo(22, 11)
      ..lineTo(22, 6)
      ..arcToPoint(const Offset(20, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(2, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 18)
      ..arcToPoint(const Offset(4, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(13, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(19, 17);
    final scale = 1 + pulse * 0.14;
    canvas.scale(scale);
    canvas.translate(-19, -17);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
