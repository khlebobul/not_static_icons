import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListEndIcon extends DrawIconBase {
  const ListEndIcon({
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
      ..moveTo(16, 5)
      ..lineTo(3, 5),
    Path()
      ..moveTo(16, 12)
      ..lineTo(3, 12),
    Path()
      ..moveTo(9, 19)
      ..lineTo(3, 19),
    Path()
      ..moveTo(16, 16)
      ..lineTo(13, 19)
      ..lineTo(16, 22),
    Path()
      ..moveTo(21, 5)
      ..lineTo(21, 17)
      ..arcToPoint(const Offset(19, 19), radius: const Radius.circular(2))
      ..lineTo(13, 19),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Return arrow compresses toward the end';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 19);
    canvas.scale(1, 1 - 0.24 * pulse);
    canvas.translate(0, -19);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
