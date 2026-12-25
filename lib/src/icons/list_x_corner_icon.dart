import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListXCornerIcon extends DrawIconBase {
  const ListXCornerIcon({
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
      ..moveTo(15, 16)
      ..lineTo(20, 21),
    Path()
      ..moveTo(16, 12)
      ..lineTo(3, 12),
    Path()
      ..moveTo(16, 5)
      ..lineTo(3, 5),
    Path()
      ..moveTo(20, 16)
      ..lineTo(15, 21),
    Path()
      ..moveTo(3, 19)
      ..lineTo(11.5, 19),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cross turns beside the last row';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(17.5, 18.5);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-17.5, -18.5);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
