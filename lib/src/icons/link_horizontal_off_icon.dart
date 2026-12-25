import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LinkHorizontalOffIcon extends DrawIconBase {
  const LinkHorizontalOffIcon({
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
      ..moveTo(9, 17)
      ..lineTo(7, 17)
      ..arcToPoint(const Offset(7, 7), radius: const Radius.circular(5)),
    Path()
      ..moveTo(15, 7)
      ..lineTo(17, 7)
      ..arcToPoint(const Offset(21, 15), radius: const Radius.circular(5)),
    Path()
      ..moveTo(8, 12)
      ..lineTo(12, 12),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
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
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.scale(1 - 0.25 * pulse);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
