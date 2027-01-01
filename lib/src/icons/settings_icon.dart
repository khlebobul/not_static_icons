import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SettingsIcon extends DrawIconBase {
  const SettingsIcon({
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
      ..moveTo(9.671, 4.136)
      ..arcToPoint(const Offset(14.33, 4.136),
          radius: const Radius.circular(2.34))
      ..arcToPoint(const Offset(17.649, 6.051),
          radius: const Radius.circular(2.34), clockwise: false)
      ..arcToPoint(const Offset(19.979, 10.084),
          radius: const Radius.circular(2.34))
      ..arcToPoint(const Offset(19.979, 13.915),
          radius: const Radius.circular(2.34), clockwise: false)
      ..arcToPoint(const Offset(17.649, 17.948),
          radius: const Radius.circular(2.34))
      ..arcToPoint(const Offset(14.33, 19.863),
          radius: const Radius.circular(2.34), clockwise: false)
      ..arcToPoint(const Offset(9.671, 19.863),
          radius: const Radius.circular(2.34))
      ..arcToPoint(const Offset(6.351, 17.948),
          radius: const Radius.circular(2.34), clockwise: false)
      ..arcToPoint(const Offset(4.021, 13.915),
          radius: const Radius.circular(2.34))
      ..arcToPoint(const Offset(4.021, 10.084),
          radius: const Radius.circular(2.34), clockwise: false)
      ..arcToPoint(const Offset(6.35, 6.051),
          radius: const Radius.circular(2.34))
      ..arcToPoint(const Offset(9.669, 4.136),
          radius: const Radius.circular(2.34), clockwise: false),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Gear turns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(1.3 * pulse);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
