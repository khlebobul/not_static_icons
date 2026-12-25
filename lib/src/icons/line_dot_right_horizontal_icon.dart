import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LineDotRightHorizontalIcon extends DrawIconBase {
  const LineDotRightHorizontalIcon({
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
      ..moveTo(3, 12)
      ..lineTo(15, 12),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 12), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Endpoint slides along the line';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(3, 0);
    canvas.scale(1 - 0.25 * pulse, 1);
    canvas.translate(-3, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(-3 * pulse, 0);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
