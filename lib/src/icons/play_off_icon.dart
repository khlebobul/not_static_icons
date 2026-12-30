import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PlayOffIcon extends DrawIconBase {
  const PlayOffIcon({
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
      ..moveTo(10.215, 4.56)
      ..lineTo(20.005, 10.27)
      ..arcToPoint(const Offset(20.008, 13.728),
          radius: const Radius.circular(2))
      ..lineTo(19.615, 13.958),
    Path()
      ..moveTo(16.042, 16.042)
      ..lineTo(8.008, 20.728)
      ..arcToPoint(const Offset(5, 19), radius: const Radius.circular(2))
      ..lineTo(5, 5),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
