import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RegexIcon extends DrawIconBase {
  const RegexIcon({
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
      ..moveTo(17, 3)
      ..lineTo(17, 13),
    Path()
      ..moveTo(12.67, 5.5)
      ..lineTo(21.33, 10.5),
    Path()
      ..moveTo(12.67, 10.5)
      ..lineTo(21.33, 5.5),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 15, 6, 6), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Asterisk turns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(17, 8);
    canvas.rotate(1.05 * pulse);
    canvas.translate(-17, -8);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
