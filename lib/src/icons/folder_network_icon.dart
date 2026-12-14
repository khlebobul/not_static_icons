import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class FolderNetworkIcon extends DrawIconBase {
  const FolderNetworkIcon({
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
      ..moveTo(12, 14)
      ..lineTo(12, 18),
    Path()
      ..moveTo(17, 4)
      ..arcToPoint(const Offset(19, 6), radius: const Radius.circular(2))
      ..lineTo(19, 12)
      ..arcToPoint(const Offset(17, 14), radius: const Radius.circular(2))
      ..lineTo(7, 14)
      ..arcToPoint(const Offset(5, 12), radius: const Radius.circular(2))
      ..lineTo(5, 4)
      ..arcToPoint(const Offset(7, 2), radius: const Radius.circular(2))
      ..lineTo(9.5, 2)
      ..arcToPoint(const Offset(10.7, 2.6), radius: const Radius.circular(1.5))
      ..lineTo(11.3, 3.4)
      ..arcToPoint(const Offset(12.5, 4),
          radius: const Radius.circular(1.5), clockwise: false)
      ..close(),
    Path()
      ..moveTo(21, 20)
      ..lineTo(14, 20),
    Path()
      ..moveTo(3, 20)
      ..lineTo(10, 20),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 20), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Network branch pulses below the folder';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12, 20);
    final scale = 1 + pulse * 0.12;
    canvas.scale(scale);
    canvas.translate(-12, -20);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
