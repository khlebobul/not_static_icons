import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListStartIcon extends DrawIconBase {
  const ListStartIcon({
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
      ..moveTo(3, 5)
      ..lineTo(9, 5),
    Path()
      ..moveTo(3, 12)
      ..lineTo(16, 12),
    Path()
      ..moveTo(3, 19)
      ..lineTo(16, 19),
    Path()
      ..moveTo(16, 8)
      ..lineTo(13, 5)
      ..lineTo(16, 2),
    Path()
      ..moveTo(21, 19)
      ..lineTo(21, 7)
      ..arcToPoint(const Offset(19, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(13, 5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Return arrow compresses toward the start';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 5);
    canvas.scale(1, 1 - 0.24 * pulse);
    canvas.translate(0, -5);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
