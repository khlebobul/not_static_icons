import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class HeadsetIcon extends DrawIconBase {
  const HeadsetIcon({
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
      ..moveTo(3, 11)
      ..lineTo(6, 11)
      ..arcToPoint(const Offset(8, 13), radius: const Radius.circular(2))
      ..lineTo(8, 16)
      ..arcToPoint(const Offset(6, 18), radius: const Radius.circular(2))
      ..lineTo(5, 18)
      ..arcToPoint(const Offset(3, 16), radius: const Radius.circular(2))
      ..close()
      ..moveTo(3, 11)
      ..arcToPoint(const Offset(21, 11),
          radius: const Radius.circular(9), largeArc: true)
      ..moveTo(21, 11)
      ..lineTo(21, 16)
      ..arcToPoint(const Offset(19, 18), radius: const Radius.circular(2))
      ..lineTo(18, 18)
      ..arcToPoint(const Offset(16, 16), radius: const Radius.circular(2))
      ..lineTo(16, 13)
      ..arcToPoint(const Offset(18, 11), radius: const Radius.circular(2))
      ..close(),
    Path()
      ..moveTo(21, 16)
      ..lineTo(21, 18)
      ..arcToPoint(const Offset(17, 22), radius: const Radius.circular(4))
      ..lineTo(12, 22),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Microphone swings toward the mouth';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(21, 16);
    canvas.rotate(.25 * pulse);
    canvas.translate(-21, -16);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
