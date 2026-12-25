import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LayerArrowDownIcon extends DrawIconBase {
  const LayerArrowDownIcon({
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
      ..moveTo(12, 10)
      ..lineTo(12, 20),
    Path()
      ..moveTo(22, 10)
      ..arcToPoint(const Offset(21.41, 10.92), radius: const Radius.circular(1))
      ..lineTo(16.333, 13.228),
    Path()
      ..moveTo(22.017, 10.005)
      ..arcToPoint(const Offset(21.42, 9.089),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(12.83, 5.179)
      ..arcToPoint(const Offset(11.17, 5.18),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2.6, 9.08)
      ..arcToPoint(const Offset(2.58, 10.911),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(7.673, 13.227),
    Path()
      ..moveTo(9, 17)
      ..lineTo(12, 20)
      ..lineTo(15, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow moves down and returns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 1.8 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
