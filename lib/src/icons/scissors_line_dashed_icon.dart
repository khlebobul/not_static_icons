import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ScissorsLineDashedIcon extends DrawIconBase {
  const ScissorsLineDashedIcon({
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
      ..moveTo(5.42, 9.42)
      ..lineTo(8, 12),
    Path()..addOval(Rect.fromCircle(center: const Offset(4, 8), radius: 2)),
    Path()
      ..moveTo(14, 6)
      ..lineTo(5.42, 14.58),
    Path()..addOval(Rect.fromCircle(center: const Offset(4, 16), radius: 2)),
    Path()
      ..moveTo(10.8, 14.8)
      ..lineTo(14, 18),
    Path()
      ..moveTo(16, 12)
      ..lineTo(14, 12),
    Path()
      ..moveTo(22, 12)
      ..lineTo(20, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Scissors follow the line';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(2.0 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
