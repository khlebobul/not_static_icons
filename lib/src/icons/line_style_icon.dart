import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LineStyleIcon extends DrawIconBase {
  const LineStyleIcon({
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
      ..moveTo(11, 5)
      ..lineTo(13, 5),
    Path()
      ..moveTo(15, 12)
      ..lineTo(21, 12),
    Path()
      ..moveTo(19, 5)
      ..lineTo(21, 5),
    Path()
      ..moveTo(3, 12)
      ..lineTo(9, 12),
    Path()
      ..moveTo(3, 19)
      ..lineTo(21, 19),
    Path()
      ..moveTo(3, 5)
      ..lineTo(5, 5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Dashes shift in opposite directions';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(1.3 * wave, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(-1.3 * wave, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
