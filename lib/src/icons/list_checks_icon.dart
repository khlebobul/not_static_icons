import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListChecksIcon extends DrawIconBase {
  const ListChecksIcon({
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
      ..moveTo(13, 5)
      ..lineTo(21, 5),
    Path()
      ..moveTo(13, 12)
      ..lineTo(21, 12),
    Path()
      ..moveTo(13, 19)
      ..lineTo(21, 19),
    Path()
      ..moveTo(3, 17)
      ..lineTo(5, 19)
      ..lineTo(9, 15),
    Path()
      ..moveTo(3, 7)
      ..lineTo(5, 9)
      ..lineTo(9, 5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Both checks pop beside the rows';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(6, 12);
    canvas.scale(1 + 0.19 * pulse);
    canvas.translate(-6, -12);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
