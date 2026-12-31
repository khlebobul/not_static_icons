import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RadioOffIcon extends DrawIconBase {
  const RadioOffIcon({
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
      ..moveTo(13.414, 13.414)
      ..arcToPoint(const Offset(10.586, 10.586),
          radius: const Radius.circular(2), largeArc: true),
    Path()
      ..moveTo(16.247, 7.761)
      ..arcToPoint(const Offset(17.991, 12.333),
          radius: const Radius.circular(6)),
    Path()
      ..moveTo(19.075, 4.933)
      ..arcToPoint(const Offset(21.309, 15.653),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(4.925, 19.067)
      ..arcToPoint(const Offset(4.925, 4.933),
          radius: const Radius.circular(10)),
    Path()
      ..moveTo(7.753, 16.239)
      ..arcToPoint(const Offset(7.753, 7.761),
          radius: const Radius.circular(6)),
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
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.28 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
