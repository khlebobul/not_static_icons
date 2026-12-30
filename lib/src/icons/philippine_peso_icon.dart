import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class PhilippinePesoIcon extends DrawIconBase {
  const PhilippinePesoIcon({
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
      ..moveTo(4, 12)
      ..lineTo(20, 12),
    Path()
      ..moveTo(4, 8)
      ..lineTo(20, 8),
    Path()
      ..moveTo(6, 20)
      ..lineTo(6, 5)
      ..arcToPoint(const Offset(7, 4), radius: const Radius.circular(1))
      ..lineTo(12, 4)
      ..arcToPoint(const Offset(12, 16), radius: const Radius.circular(6))
      ..lineTo(6, 16),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Crossbars slide right';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(1.5 * pulse, 0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
