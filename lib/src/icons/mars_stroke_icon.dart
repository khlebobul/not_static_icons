import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MarsStrokeIcon extends DrawIconBase {
  const MarsStrokeIcon({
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
      ..moveTo(14, 6)
      ..lineTo(18, 10),
    Path()
      ..moveTo(17, 3)
      ..lineTo(21, 3)
      ..lineTo(21, 7),
    Path()
      ..moveTo(21, 3)
      ..lineTo(13.25, 10.75),
    Path()..addOval(Rect.fromCircle(center: const Offset(9, 15), radius: 6)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow swings around the ring';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(9, 15);
    canvas.rotate(0.12 * wave);
    canvas.translate(-9, -15);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
