import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class FolderUserIcon extends DrawIconBase {
  const FolderUserIcon({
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
      ..moveTo(10.254, 20)
      ..lineTo(4, 20)
      ..arcToPoint(const Offset(2, 18), radius: const Radius.circular(2))
      ..lineTo(2, 5)
      ..arcToPoint(const Offset(4, 3), radius: const Radius.circular(2))
      ..lineTo(7.9, 3)
      ..arcToPoint(const Offset(9.59, 3.9), radius: const Radius.circular(2))
      ..lineTo(10.4, 5.1)
      ..arcToPoint(const Offset(12.07, 6),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 6)
      ..arcToPoint(const Offset(22, 8), radius: const Radius.circular(2))
      ..lineTo(22, 9.255),
    Path()
      ..moveTo(22, 22)
      ..arcToPoint(const Offset(14, 22),
          radius: const Radius.circular(4), clockwise: false),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 15), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'User symbol pulses beside the folder';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(18, 17);
    final scale = 1 - pulse * 0.12;
    canvas.scale(scale);
    canvas.translate(-18, -17);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
