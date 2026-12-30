import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NotepadTextIcon extends DrawIconBase {
  const NotepadTextIcon({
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
      ..moveTo(8, 2)
      ..lineTo(8, 6),
    Path()
      ..moveTo(12, 2)
      ..lineTo(12, 6),
    Path()
      ..moveTo(16, 2)
      ..lineTo(16, 6),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(4, 4, 16, 18), const Radius.circular(2))),
    Path()
      ..moveTo(8, 10)
      ..lineTo(14, 10),
    Path()
      ..moveTo(8, 14)
      ..lineTo(16, 14),
    Path()
      ..moveTo(8, 18)
      ..lineTo(13, 18),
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
    canvas.save();
    canvas.translate(1.5 * pulse, 0);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.restore();
  }
}
