import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HandshakeIcon extends DrawIconBase {
  const HandshakeIcon({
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
      ..moveTo(11, 17)
      ..lineTo(13, 19)
      ..arcToPoint(const Offset(16, 16),
          radius: const Radius.circular(1), largeArc: true, clockwise: false),
    Path()
      ..moveTo(14, 14)
      ..lineTo(16.5, 16.5)
      ..arcToPoint(const Offset(19.5, 13.5),
          radius: const Radius.circular(1), largeArc: true, clockwise: false)
      ..lineTo(15.62, 9.62)
      ..arcToPoint(const Offset(11.38, 9.62),
          radius: const Radius.circular(3), clockwise: false)
      ..lineTo(10.5, 10.5)
      ..arcToPoint(const Offset(7.5, 7.5),
          radius: const Radius.circular(1), largeArc: true)
      ..lineTo(10.31, 4.69)
      ..arcToPoint(const Offset(17.37, 3.82),
          radius: const Radius.circular(5.79))
      ..lineTo(17.84, 4.1)
      ..arcToPoint(const Offset(19.26, 4.35),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21, 4),
    Path()
      ..moveTo(21, 3)
      ..lineTo(22, 14)
      ..lineTo(20, 14),
    Path()
      ..moveTo(3, 3)
      ..lineTo(2, 14)
      ..lineTo(8.5, 20.5)
      ..arcToPoint(const Offset(11.5, 17.5),
          radius: const Radius.circular(1), largeArc: true, clockwise: false),
    Path()
      ..moveTo(3, 4)
      ..lineTo(11, 4),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Joined hands shake up and down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, 1.2 * wave);
    canvas.translate(12, 12);
    canvas.scale(1 - .08 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
