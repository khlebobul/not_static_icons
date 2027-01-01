import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SummaryIcon extends DrawIconBase {
  const SummaryIcon({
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
      ..moveTo(15, 4)
      ..lineTo(7, 4),
    Path()
      ..moveTo(18, 16)
      ..lineTo(21, 19)
      ..lineTo(18, 22),
    Path()
      ..moveTo(3, 4)
      ..lineTo(3, 17)
      ..arcToPoint(const Offset(5, 19),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(21, 19),
    Path()
      ..moveTo(7, 14)
      ..lineTo(14, 14),
    Path()
      ..moveTo(7, 9)
      ..lineTo(19, 9),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Marker slides left';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(-1.5 * pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
