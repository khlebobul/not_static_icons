import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListXIcon extends DrawIconBase {
  const ListXIcon({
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
      ..moveTo(11, 12)
      ..lineTo(3, 12),
    Path()
      ..moveTo(16, 19)
      ..lineTo(3, 19),
    Path()
      ..moveTo(15.5, 9.5)
      ..lineTo(20.5, 14.5),
    Path()
      ..moveTo(20.5, 9.5)
      ..lineTo(15.5, 14.5),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Cross shakes beside the row';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(1.3 * wave, 0);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
