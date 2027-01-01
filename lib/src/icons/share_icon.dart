import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ShareIcon extends DrawIconBase {
  const ShareIcon({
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
      ..lineTo(12, 15),
    Path()
      ..moveTo(16, 6)
      ..lineTo(12, 2)
      ..lineTo(8, 6),
    Path()
      ..moveTo(4, 12)
      ..lineTo(4, 20)
      ..arcToPoint(const Offset(6, 22),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(18, 22)
      ..arcToPoint(const Offset(20, 20),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(20, 12),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Arrow dips and rises';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(0, 1.8 * pulse);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
