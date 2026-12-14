import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ArchiveArrowDownIcon extends DrawIconBase {
  const ArchiveArrowDownIcon({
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
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 3, 20, 5), const Radius.circular(1))),
    Path()
      ..moveTo(4, 8)
      ..lineTo(4, 19)
      ..arcToPoint(const Offset(6, 21),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(6.343, 21),
    Path()
      ..moveTo(20, 8)
      ..lineTo(20, 19)
      ..arcToPoint(const Offset(18, 21), radius: const Radius.circular(2))
      ..lineTo(17.657, 21),
    Path()
      ..moveTo(9, 18)
      ..lineTo(12, 21)
      ..lineTo(15, 18),
    Path()
      ..moveTo(12, 12)
      ..lineTo(12, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow shapes slide down and return';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, pulse);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
