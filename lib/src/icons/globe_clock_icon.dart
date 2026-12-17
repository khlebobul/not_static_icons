import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class GlobeClockIcon extends DrawIconBase {
  const GlobeClockIcon({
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
      ..moveTo(15.5, 15.758)
      ..arcToPoint(const Offset(12.001, 22),
          radius: const Radius.circular(14.5))
      ..arcToPoint(const Offset(9.5, 2.316), radius: const Radius.circular(10)),
    Path()
      ..moveTo(17, 5.5)
      ..lineTo(17, 7.2)
      ..lineTo(18, 7.825),
    Path()
      ..moveTo(2, 12)
      ..lineTo(9.5, 12),
    Path()
      ..moveTo(21.678, 14.5)
      ..arcToPoint(const Offset(12.001, 22), radius: const Radius.circular(10))
      ..arcToPoint(const Offset(7.992, 12),
          radius: const Radius.circular(14.48))
      ..arcToPoint(const Offset(8.299, 9), radius: const Radius.circular(16)),
    Path()..addOval(Rect.fromCircle(center: const Offset(17, 7), radius: 5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Clock hands sweep around the dial';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(17, 7.2);
    canvas.rotate(3.14 * pulse);
    canvas.translate(-17, -7.2);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
