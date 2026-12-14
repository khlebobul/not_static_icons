import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class FolderPlusCornerIcon extends DrawIconBase {
  const FolderPlusCornerIcon({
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
      ..moveTo(16, 17)
      ..lineTo(22, 17),
    Path()
      ..moveTo(19, 14)
      ..lineTo(19, 20),
    Path()
      ..moveTo(22, 11.354)
      ..lineTo(22, 8)
      ..arcToPoint(const Offset(20, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(12.1, 6)
      ..arcToPoint(const Offset(10.41, 5.1), radius: const Radius.circular(2))
      ..lineTo(9.6, 3.9)
      ..arcToPoint(const Offset(7.93, 3),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(4, 3)
      ..arcToPoint(const Offset(2, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 18)
      ..arcToPoint(const Offset(4, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(13.354, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(19, 17);
    final scale = 1 + pulse * 0.14;
    canvas.scale(scale);
    canvas.translate(-19, -17);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
