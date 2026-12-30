import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PlayingCardsFanIcon extends DrawIconBase {
  const PlayingCardsFanIcon({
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
      ..moveTo(12.65, 7.65)
      ..arcToPoint(const Offset(15.279, 6.604),
          radius: const Radius.circular(2))
      ..lineTo(20.789, 8.978)
      ..arcToPoint(const Offset(21.835, 11.606),
          radius: const Radius.circular(2))
      ..lineTo(17.878, 20.79)
      ..arcToPoint(const Offset(15.25, 21.836),
          radius: const Radius.circular(2))
      ..lineTo(9.74, 19.462)
      ..arcToPoint(const Offset(8.694, 16.834),
          radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(18, 7.777)
      ..lineTo(18, 4)
      ..arcToPoint(const Offset(16, 2),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(10, 2)
      ..arcToPoint(const Offset(8, 4),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8, 14)
      ..arcToPoint(const Offset(9.137, 15.805),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(8, 4.389)
      ..lineTo(3.636, 5.198)
      ..arcToPoint(const Offset(2.034, 7.528),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(3.856, 17.361)
      ..arcToPoint(const Offset(6.187, 18.963),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8.729, 18.493),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cards rock together';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.05 * wave);
    canvas.translate(-12, -12);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
