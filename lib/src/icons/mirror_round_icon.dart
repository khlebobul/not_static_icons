import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MirrorRoundIcon extends DrawIconBase {
  const MirrorRoundIcon({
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
      ..moveTo(10, 6.6)
      ..lineTo(8.6, 8),
    Path()
      ..moveTo(12, 18)
      ..lineTo(12, 22),
    Path()
      ..moveTo(15, 7.5)
      ..lineTo(9.5, 13),
    Path()
      ..moveTo(7, 22)
      ..lineTo(17, 22),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 10), radius: 8)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Reflection glides across the mirror';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(1.6 * wave, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
