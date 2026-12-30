import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NotebookTabsIcon extends DrawIconBase {
  const NotebookTabsIcon({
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
      ..moveTo(15, 2)
      ..lineTo(15, 22),
    Path()
      ..moveTo(15, 7)
      ..lineTo(20, 7),
    Path()
      ..moveTo(15, 12)
      ..lineTo(20, 12),
    Path()
      ..moveTo(15, 17)
      ..lineTo(20, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Tab dividers slide down';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(0, 1.5 * pulse);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.restore();
  }
}
