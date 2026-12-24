import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class KeyboardOffIcon extends DrawIconBase {
  const KeyboardOffIcon({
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
      ..moveTo(20, 4)
      ..arcToPoint(const Offset(22, 6), radius: const Radius.circular(2)),
    Path()
      ..moveTo(22, 6)
      ..lineTo(22, 16.41),
    Path()
      ..moveTo(7, 16)
      ..lineTo(16, 16),
    Path()
      ..moveTo(9.69, 4)
      ..lineTo(20, 4),
    Path()
      ..moveTo(14, 8)
      ..lineTo(14.01, 8),
    Path()
      ..moveTo(18, 8)
      ..lineTo(18.01, 8),
    Path()
      ..moveTo(2, 2)
      ..lineTo(22, 22),
    Path()
      ..moveTo(20, 20)
      ..lineTo(4, 20)
      ..arcToPoint(const Offset(2, 18), radius: const Radius.circular(2))
      ..lineTo(2, 6)
      ..arcToPoint(const Offset(4, 4), radius: const Radius.circular(2)),
    Path()
      ..moveTo(6, 8)
      ..lineTo(6.01, 8),
    Path()
      ..moveTo(8, 12)
      ..lineTo(8.01, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Space bar dips beneath the slash';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.save();
    canvas.translate(0, 1.3 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
