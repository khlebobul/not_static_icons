import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ChevronsRightLeftOffsetIcon extends DrawIconBase {
  const ChevronsRightLeftOffsetIcon({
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
      ..moveTo(17, 13)
      ..lineTo(12, 8)
      ..lineTo(17, 3),
    Path()
      ..moveTo(7, 21)
      ..lineTo(12, 16)
      ..lineTo(7, 11),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Chevrons separate horizontally';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(3 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(-3 * pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
