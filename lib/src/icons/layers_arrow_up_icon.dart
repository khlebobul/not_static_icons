import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LayersArrowUpIcon extends DrawIconBase {
  const LayersArrowUpIcon({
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
      ..moveTo(12, 12)
      ..lineTo(12, 2),
    Path()
      ..moveTo(2, 17.002)
      ..arcToPoint(const Offset(2.58, 17.912),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11.18, 21.822)
      ..arcToPoint(const Offset(12.83, 21.822),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21.41, 17.922)
      ..arcToPoint(const Offset(22, 17.002),
          radius: const Radius.circular(1), clockwise: false),
    Path()
      ..moveTo(7.674, 8.774)
      ..lineTo(2.58, 11.09)
      ..arcToPoint(const Offset(2.58, 12.912),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11.18, 16.822)
      ..arcToPoint(const Offset(12.83, 16.822),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21.41, 12.922)
      ..arcToPoint(const Offset(22, 12.002),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(21.41, 11.08),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16.332, 8.772),
    Path()
      ..moveTo(9, 5)
      ..lineTo(12, 2)
      ..lineTo(15, 5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow pulls back before sliding up';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 2 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
