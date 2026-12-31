import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class QuestionMarkIcon extends DrawIconBase {
  const QuestionMarkIcon({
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
      ..moveTo(12, 15)
      ..cubicTo(12, 12.52, 17, 12.01, 17, 8.5)
      ..arcToPoint(const Offset(7, 8.5),
          radius: const Radius.elliptical(5, 4.5), clockwise: false),
    Path()
      ..moveTo(12, 20)
      ..lineTo(12.01, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Question mark tilts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(12, 15);
    canvas.rotate(0.25 * wave);
    canvas.translate(-12, -15);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
