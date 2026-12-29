import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MicrowaveIcon extends DrawIconBase {
  const MicrowaveIcon({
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
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(2, 4, 20, 15), const Radius.circular(2))),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(6, 8, 8, 7), const Radius.circular(1))),
    Path()
      ..moveTo(18, 8)
      ..lineTo(18, 15),
    Path()
      ..moveTo(6, 19)
      ..lineTo(6, 21),
    Path()
      ..moveTo(18, 19)
      ..lineTo(18, 21),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Window contracts toward the hinge';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(6, 0);
    canvas.scale(1 - 0.38 * pulse, 1);
    canvas.translate(-6, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
