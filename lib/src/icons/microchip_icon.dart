import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MicrochipIcon extends DrawIconBase {
  const MicrochipIcon({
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
      ..moveTo(10, 12)
      ..lineTo(14, 12),
    Path()
      ..moveTo(10, 17)
      ..lineTo(14, 17),
    Path()
      ..moveTo(10, 7)
      ..lineTo(14, 7),
    Path()
      ..moveTo(18, 12)
      ..lineTo(20, 12),
    Path()
      ..moveTo(18, 18)
      ..lineTo(20, 18),
    Path()
      ..moveTo(18, 6)
      ..lineTo(20, 6),
    Path()
      ..moveTo(4, 12)
      ..lineTo(6, 12),
    Path()
      ..moveTo(4, 18)
      ..lineTo(6, 18),
    Path()
      ..moveTo(4, 6)
      ..lineTo(6, 6),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(6, 2, 12, 20), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Connector pins retract';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.save();
    canvas.translate(18, 0);
    canvas.scale(1 - 0.65 * pulse, 1);
    canvas.translate(-18, 0);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(6, 0);
    canvas.scale(1 - 0.65 * pulse, 1);
    canvas.translate(-6, 0);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.restore();
  }
}
