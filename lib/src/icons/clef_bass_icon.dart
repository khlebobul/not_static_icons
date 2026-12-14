import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ClefBassIcon extends DrawIconBase {
  const ClefBassIcon({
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
      ..moveTo(19, 11)
      ..lineTo(19.01, 11),
    Path()
      ..moveTo(19, 6)
      ..lineTo(19.01, 6),
    Path()
      ..moveTo(5, 8)
      ..cubicTo(5, 4, 9, 4, 9, 4)
      ..cubicTo(15, 4, 15, 10, 15, 10)
      ..cubicTo(15, 17, 5, 21, 5, 21),
    Path()..addOval(Rect.fromCircle(center: const Offset(7, 8), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Bass clef sways beside its dots';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(9, 10);
    canvas.rotate(pulse * 0.12);
    canvas.translate(-9, -10);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
