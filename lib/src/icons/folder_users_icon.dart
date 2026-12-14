import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class FolderUsersIcon extends DrawIconBase {
  const FolderUsersIcon({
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
      ..moveTo(5.254, 20)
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
    Path()..addOval(Rect.fromCircle(center: const Offset(13, 15), radius: 3)),
    Path()
      ..moveTo(17, 22)
      ..arcToPoint(const Offset(9, 22),
          radius: const Radius.circular(4), clockwise: false),
    Path()
      ..moveTo(22, 22)
      ..arcToPoint(const Offset(20.24, 18.686),
          radius: const Radius.circular(4), clockwise: false)
      ..arcToPoint(const Offset(20.1, 17.143), radius: const Radius.circular(1))
      ..arcToPoint(const Offset(19.5, 12.402),
          radius: const Radius.circular(3), clockwise: false),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'User silhouettes pulse beside the folder';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.save();
    canvas.translate(16, 17);
    final scale = 1 - pulse * 0.12;
    canvas.scale(scale);
    canvas.translate(-16, -17);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
