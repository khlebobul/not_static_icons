import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ListTodoIcon extends DrawIconBase {
  const ListTodoIcon({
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
      ..moveTo(13, 5)
      ..lineTo(21, 5),
    Path()
      ..moveTo(13, 12)
      ..lineTo(21, 12),
    Path()
      ..moveTo(13, 19)
      ..lineTo(21, 19),
    Path()
      ..moveTo(3, 17)
      ..lineTo(5, 19)
      ..lineTo(9, 15),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 4, 6, 6), const Radius.circular(1))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Completed item pops beside the list';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.save();
    canvas.translate(6, 17);
    canvas.scale(1 + 0.35 * pulse);
    canvas.translate(-6, -17);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
