import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PuzzleIcon extends DrawIconBase {
  const PuzzleIcon({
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
      ..moveTo(15.39, 4.39)
      ..arcToPoint(const Offset(17.07, 3.916),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(20.084, 6.931),
          radius: const Radius.circular(2.5), largeArc: true)
      ..arcToPoint(const Offset(19.61, 8.611),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(21.293, 10.293)
      ..arcToPoint(const Offset(21.293, 13.707),
          radius: const Radius.circular(2.414))
      ..lineTo(19.61, 15.39)
      ..arcToPoint(const Offset(17.93, 14.916),
          radius: const Radius.circular(1))
      ..arcToPoint(const Offset(14.916, 17.931),
          radius: const Radius.circular(2.5), largeArc: true, clockwise: false)
      ..arcToPoint(const Offset(15.39, 19.611),
          radius: const Radius.circular(1))
      ..lineTo(13.707, 21.293)
      ..arcToPoint(const Offset(10.293, 21.293),
          radius: const Radius.circular(2.414))
      ..lineTo(8.61, 19.61)
      ..arcToPoint(const Offset(6.93, 20.084),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(3.916, 17.069),
          radius: const Radius.circular(2.5), largeArc: true)
      ..arcToPoint(const Offset(4.39, 15.389),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(2.707, 13.707)
      ..arcToPoint(const Offset(2.707, 10.293),
          radius: const Radius.circular(2.414))
      ..lineTo(4.39, 8.61)
      ..arcToPoint(const Offset(6.07, 9.084), radius: const Radius.circular(1))
      ..arcToPoint(const Offset(9.084, 6.069),
          radius: const Radius.circular(2.5), largeArc: true, clockwise: false)
      ..arcToPoint(const Offset(8.61, 4.389), radius: const Radius.circular(1))
      ..lineTo(10.293, 2.707)
      ..arcToPoint(const Offset(13.707, 2.707),
          radius: const Radius.circular(2.414))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Piece turns into place';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.08 * pulse);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
