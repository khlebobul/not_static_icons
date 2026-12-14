import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class BridgeIcon extends DrawIconBase {
  const BridgeIcon({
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
      ..moveTo(10, 9.728)
      ..lineTo(10, 16),
    Path()
      ..moveTo(14, 9.728)
      ..lineTo(14, 16),
    Path()
      ..moveTo(18, 20)
      ..lineTo(18, 4),
    Path()
      ..moveTo(22, 11)
      ..lineTo(18, 7)
      ..arcToPoint(const Offset(6, 7), radius: const Radius.circular(7.5))
      ..lineTo(2, 11),
    Path()
      ..moveTo(22, 16)
      ..lineTo(2, 16),
    Path()
      ..moveTo(6, 20)
      ..lineTo(6, 4),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Bridge deck flexes';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(0, pulse * 0.8);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
