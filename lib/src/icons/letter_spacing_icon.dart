import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LetterSpacingIcon extends DrawIconBase {
  const LetterSpacingIcon({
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
      ..moveTo(15, 14)
      ..lineTo(9, 14),
    Path()
      ..moveTo(21, 3)
      ..lineTo(21, 21),
    Path()
      ..moveTo(3, 3)
      ..lineTo(3, 21),
    Path()
      ..moveTo(8, 16)
      ..lineTo(11.453, 8.352)
      ..arcToPoint(const Offset(12.547, 8.353),
          radius: const Radius.circular(0.6))
      ..lineTo(16, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Spacing guides close in';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 0);
    canvas.scale(1 - 0.23 * pulse, 1);
    canvas.translate(-12, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
