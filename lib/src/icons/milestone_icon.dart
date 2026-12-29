import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MilestoneIcon extends DrawIconBase {
  const MilestoneIcon({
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
      ..moveTo(12, 13)
      ..lineTo(12, 21),
    Path()
      ..moveTo(12, 3)
      ..lineTo(12, 6),
    Path()
      ..moveTo(18.172, 6)
      ..arcToPoint(const Offset(19.586, 6.586),
          radius: const Radius.circular(2))
      ..lineTo(21.646, 8.646)
      ..arcToPoint(const Offset(21.646, 10.354),
          radius: const Radius.circular(1.207))
      ..lineTo(19.586, 12.414)
      ..arcToPoint(const Offset(18.172, 13), radius: const Radius.circular(2))
      ..lineTo(4, 13)
      ..arcToPoint(const Offset(3, 12), radius: const Radius.circular(1))
      ..lineTo(3, 7)
      ..arcToPoint(const Offset(4, 6), radius: const Radius.circular(1))
      ..close(),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Sign pulls back and slides right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(-1.25 * pulse, 0);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
