import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LayersArrowDownIcon extends DrawIconBase {
  const LayersArrowDownIcon({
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
      ..moveTo(12, 7)
      ..lineTo(12, 22),
    Path()
      ..moveTo(2, 12)
      ..arcToPoint(const Offset(2.58, 12.91),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(7.673, 15.226),
    Path()
      ..moveTo(22, 12)
      ..arcToPoint(const Offset(21.41, 12.92), radius: const Radius.circular(1))
      ..lineTo(16.333, 15.228),
    Path()
      ..moveTo(8, 10.37)
      ..lineTo(2.6, 7.91)
      ..arcToPoint(const Offset(2.6, 6.079), radius: const Radius.circular(1))
      ..lineTo(11.17, 2.179)
      ..arcToPoint(const Offset(12.83, 2.18), radius: const Radius.circular(2))
      ..lineTo(21.42, 6.09)
      ..arcToPoint(const Offset(21.42, 7.921), radius: const Radius.circular(1))
      ..lineTo(16.028, 10.371),
    Path()
      ..moveTo(9, 19)
      ..lineTo(12, 22)
      ..lineTo(15, 19),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow pulls back before sliding down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(0, -2 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
