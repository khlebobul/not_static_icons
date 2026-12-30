import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class NigerianNairaIcon extends DrawIconBase {
  const NigerianNairaIcon({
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
      ..moveTo(4, 10)
      ..lineTo(20, 10),
    Path()
      ..moveTo(4, 14)
      ..lineTo(20, 14),
    Path()
      ..moveTo(6, 20)
      ..lineTo(6, 4.25)
      ..arcToPoint(const Offset(6.455, 4.107),
          radius: const Radius.circular(0.25))
      ..lineTo(17.545, 19.893)
      ..arcToPoint(const Offset(18, 19.749),
          radius: const Radius.circular(0.25), clockwise: false)
      ..lineTo(18, 4),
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
