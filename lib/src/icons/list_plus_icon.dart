import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListPlusIcon extends DrawIconBase {
  const ListPlusIcon({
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
      ..moveTo(18, 9)
      ..lineTo(18, 15),
    Path()
      ..moveTo(21, 12)
      ..lineTo(15, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus spins beside the middle row';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(18, 12);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-18, -12);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
