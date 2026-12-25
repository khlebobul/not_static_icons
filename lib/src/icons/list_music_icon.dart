import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListMusicIcon extends DrawIconBase {
  const ListMusicIcon({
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
      ..moveTo(11, 19)
      ..lineTo(3, 19),
    Path()
      ..moveTo(21, 16)
      ..lineTo(21, 5),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 16), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Note bounces beside the list';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, -2 * pulse);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
