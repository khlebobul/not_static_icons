import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LayerArrowUpIcon extends DrawIconBase {
  const LayerArrowUpIcon({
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
      ..lineTo(12, 4),
    Path()
      ..moveTo(7.674, 10.774)
      ..lineTo(2.58, 13.09)
      ..arcToPoint(const Offset(2.58, 14.912),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(11.18, 18.822)
      ..arcToPoint(const Offset(12.83, 18.822),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21.41, 14.922)
      ..arcToPoint(const Offset(22, 14.002),
          radius: const Radius.circular(1), clockwise: false)
      ..arcToPoint(const Offset(21.41, 13.08),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(16.332, 10.772),
    Path()
      ..moveTo(9, 7)
      ..lineTo(12, 4)
      ..lineTo(15, 7),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow moves up and returns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, -1.8 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
