import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PipetteIcon extends DrawIconBase {
  const PipetteIcon({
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
      ..moveTo(12, 9)
      ..lineTo(3.586, 17.414)
      ..arcToPoint(const Offset(3, 18.828),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3, 20.172)
      ..arcToPoint(const Offset(2.414, 21.586),
          radius: const Radius.circular(2))
      ..arcToPoint(const Offset(3.828, 21), radius: const Radius.circular(2))
      ..lineTo(5.172, 21)
      ..arcToPoint(const Offset(6.586, 20.414),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(15, 12),
    Path()
      ..moveTo(18, 9)
      ..lineTo(18.4, 9.4)
      ..arcToPoint(const Offset(15.4, 12.4),
          radius: const Radius.circular(1), largeArc: true)
      ..lineTo(11.6, 8.6)
      ..arcToPoint(const Offset(14.6, 5.6),
          radius: const Radius.circular(1), largeArc: true)
      ..lineTo(15, 6)
      ..lineTo(18.4, 2.6)
      ..arcToPoint(const Offset(21.4, 5.6),
          radius: const Radius.circular(1), largeArc: true)
      ..close(),
    Path()
      ..moveTo(2, 22)
      ..lineTo(2.414, 21.586),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Pipette tilts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.045 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
