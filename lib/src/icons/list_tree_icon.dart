import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListTreeIcon extends DrawIconBase {
  const ListTreeIcon({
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
      ..moveTo(8, 5)
      ..lineTo(21, 5),
    Path()
      ..moveTo(13, 12)
      ..lineTo(21, 12),
    Path()
      ..moveTo(13, 19)
      ..lineTo(21, 19),
    Path()
      ..moveTo(3, 10)
      ..arcToPoint(const Offset(5, 12),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8, 12),
    Path()
      ..moveTo(3, 5)
      ..lineTo(3, 17)
      ..arcToPoint(const Offset(5, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(8, 19),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Nested rows retract toward the branch';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(13, 0);
    canvas.scale(1 - 0.38 * pulse, 1);
    canvas.translate(-13, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
