import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LogsIcon extends DrawIconBase {
  const LogsIcon({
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
      ..lineTo(4, 5),
    Path()
      ..moveTo(3, 12)
      ..lineTo(4, 12),
    Path()
      ..moveTo(3, 19)
      ..lineTo(4, 19),
    Path()
      ..moveTo(8, 5)
      ..lineTo(9, 5),
    Path()
      ..moveTo(8, 12)
      ..lineTo(9, 12),
    Path()
      ..moveTo(8, 19)
      ..lineTo(9, 19),
    Path()
      ..moveTo(13, 5)
      ..lineTo(21, 5),
    Path()
      ..moveTo(13, 12)
      ..lineTo(21, 12),
    Path()
      ..moveTo(13, 19)
      ..lineTo(21, 19),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Outer rows shorten and expand';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.save();
    canvas.translate(13, 0);
    canvas.scale(1 - 0.42 * pulse, 1);
    canvas.translate(-13, 0);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.restore();
  }
}
