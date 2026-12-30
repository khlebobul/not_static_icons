import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NotebookTextIcon extends DrawIconBase {
  const NotebookTextIcon({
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
      ..moveTo(2, 6)
      ..lineTo(6, 6),
    Path()
      ..moveTo(2, 10)
      ..lineTo(6, 10),
    Path()
      ..moveTo(2, 14)
      ..lineTo(6, 14),
    Path()
      ..moveTo(2, 18)
      ..lineTo(6, 18),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(4, 2, 16, 20), const Radius.circular(2))),
    Path()
      ..moveTo(9.5, 8)
      ..lineTo(14.5, 8),
    Path()
      ..moveTo(9.5, 12)
      ..lineTo(16, 12),
    Path()
      ..moveTo(9.5, 16)
      ..lineTo(14, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Text shifts to the right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(pulse, 0);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.restore();
  }
}
