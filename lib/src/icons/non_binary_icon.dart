import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NonBinaryIcon extends DrawIconBase {
  const NonBinaryIcon({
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
      ..moveTo(12, 2)
      ..lineTo(12, 12),
    Path()
      ..moveTo(8.5, 4)
      ..lineTo(15.5, 8),
    Path()
      ..moveTo(8.5, 8)
      ..lineTo(15.5, 4),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 17), radius: 5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Upper spokes turn';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(12, 6);
    canvas.rotate(0.45 * pulse);
    canvas.translate(-12, -6);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
