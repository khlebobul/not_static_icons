import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LaptopMinimalOffIcon extends DrawIconBase {
  const LaptopMinimalOffIcon({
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
      ..moveTo(11, 4)
      ..lineTo(19, 4)
      ..arcToPoint(const Offset(21, 6), radius: const Radius.circular(2))
      ..lineTo(21, 14),
    Path()
      ..moveTo(16, 16)
      ..lineTo(5, 16)
      ..arcToPoint(const Offset(3, 14), radius: const Radius.circular(2))
      ..lineTo(3, 6)
      ..arcToPoint(const Offset(4, 4.258), radius: const Radius.circular(2)),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(2, 20)
      ..lineTo(20, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Diagonal slash retracts from both ends';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
