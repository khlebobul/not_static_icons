import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Layers2Icon extends DrawIconBase {
  const Layers2Icon({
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
      ..moveTo(13, 13.74)
      ..arcToPoint(const Offset(11, 13.74), radius: const Radius.circular(2))
      ..lineTo(2.5, 8.87)
      ..arcToPoint(const Offset(2.5, 7.13), radius: const Radius.circular(1))
      ..lineTo(11, 2.26)
      ..arcToPoint(const Offset(13, 2.26), radius: const Radius.circular(2))
      ..lineTo(21.5, 7.13)
      ..arcToPoint(const Offset(21.5, 8.87), radius: const Radius.circular(1))
      ..close(),
    Path()
      ..moveTo(20, 14.285)
      ..lineTo(21.5, 15.13)
      ..arcToPoint(const Offset(21.5, 16.87), radius: const Radius.circular(1))
      ..lineTo(13, 21.74)
      ..arcToPoint(const Offset(11, 21.74), radius: const Radius.circular(2))
      ..lineTo(2.5, 16.87)
      ..arcToPoint(const Offset(2.5, 15.13), radius: const Radius.circular(1))
      ..lineTo(4, 14.285),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Top layer lifts off the stack';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, -0.45 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(0, 0.45 * pulse);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
