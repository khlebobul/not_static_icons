import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ScooterIcon extends DrawIconBase {
  const ScooterIcon({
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
      ..moveTo(21, 4)
      ..lineTo(17.5, 4)
      ..lineTo(19.5, 15.05),
    Path()
      ..moveTo(6.95, 17)
      ..lineTo(12.092, 17)
      ..cubicTo(12.615, 17, 13.042, 16.594, 13.155, 16.084)
      ..arcToPoint(const Offset(18.5, 11.075),
          radius: const Radius.circular(6.5)),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(19.5, 17.5), radius: 2.5)),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(4.5, 17.5), radius: 2.5)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Scooter rolls forward';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(22.0, 12.0);
    canvas.scale(1 - 0.14 * pulse, 1);
    canvas.translate(-22.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
