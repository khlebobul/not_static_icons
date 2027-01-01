import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Scale3DIcon extends DrawIconBase {
  const Scale3DIcon({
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
      ..moveTo(5, 7)
      ..lineTo(5, 18)
      ..arcToPoint(const Offset(6, 19),
          radius: const Radius.circular(1), clockwise: false)
      ..lineTo(17, 19),
    Path()
      ..moveTo(5.293, 18.707)
      ..lineTo(11, 13),
    Path()..addOval(Rect.fromCircle(center: const Offset(19, 19), radius: 2)),
    Path()..addOval(Rect.fromCircle(center: const Offset(5, 5), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Handles move inward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(5.0, 19.0);
    canvas.scale(1 - 0.18 * pulse);
    canvas.translate(-5.0, -19.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
