import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShuttlecockIcon extends DrawIconBase {
  const ShuttlecockIcon({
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
      ..moveTo(12, 18)
      ..lineTo(6, 12)
      ..lineTo(3.204, 14.796)
      ..arcToPoint(const Offset(9.204, 20.796),
          radius: const Radius.circular(1), clockwise: false)
      ..close(),
    Path()
      ..moveTo(19, 10)
      ..lineTo(21.316, 10.772)
      ..arcToPoint(const Offset(22, 11.721), radius: const Radius.circular(1))
      ..lineTo(22, 14.256)
      ..arcToPoint(const Offset(21.287, 15.214),
          radius: const Radius.circular(1))
      ..lineTo(12, 18),
    Path()
      ..moveTo(3.204, 14.796)
      ..lineTo(9.204, 20.796),
    Path()
      ..moveTo(6, 12)
      ..lineTo(8.786, 2.713)
      ..arcToPoint(const Offset(9.744, 2), radius: const Radius.circular(1))
      ..lineTo(12.279, 2)
      ..arcToPoint(const Offset(13.228, 2.684),
          radius: const Radius.circular(1))
      ..lineTo(14, 5),
    Path()
      ..moveTo(8, 14)
      ..lineTo(14, 5)
      ..lineTo(18, 5)
      ..arcToPoint(const Offset(19, 6), radius: const Radius.circular(1))
      ..lineTo(19, 10)
      ..lineTo(10, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Shuttlecock dives';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(4.0, 20.0);
    canvas.scale(1 - 0.17 * pulse);
    canvas.translate(-4.0, -20.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
