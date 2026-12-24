import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class JapaneseYenIcon extends DrawIconBase {
  const JapaneseYenIcon({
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
      ..moveTo(12, 12)
      ..lineTo(12, 20),
    Path()
      ..moveTo(6, 4)
      ..lineTo(12, 12)
      ..lineTo(18, 4),
    Path()
      ..moveTo(8, 13)
      ..lineTo(16, 13),
    Path()
      ..moveTo(8, 17)
      ..lineTo(16, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Yen bars slide apart and back';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(-1.6 * wave, 0);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(1.6 * wave, 0);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
