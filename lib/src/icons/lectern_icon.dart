import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LecternIcon extends DrawIconBase {
  const LecternIcon({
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
      ..moveTo(15, 13)
      ..lineTo(19, 13)
      ..arcToPoint(const Offset(20.901, 11.62),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21.958, 7.287)
      ..arcToPoint(const Offset(21, 6),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(3, 6)
      ..arcToPoint(const Offset(2.042, 7.287),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(3.1, 11.621)
      ..arcToPoint(const Offset(5.001, 13),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(9.001, 13),
    Path()
      ..moveTo(15, 22)
      ..lineTo(15, 11)
      ..arcToPoint(const Offset(14, 10),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(10, 10)
      ..arcToPoint(const Offset(9, 11),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(9, 22),
    Path()
      ..moveTo(18, 22)
      ..lineTo(6, 22),
    Path()
      ..moveTo(18, 6)
      ..lineTo(18, 3)
      ..arcToPoint(const Offset(17, 2),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(14, 2),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Microphone tilts toward the speaker';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(18, 6);
    canvas.rotate(-0.38 * pulse);
    canvas.translate(-18, -6);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
