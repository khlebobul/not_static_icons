import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class Share2Icon extends DrawIconBase {
  const Share2Icon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 5), radius: 3)),
    Path()..addOval(Rect.fromCircle(center: const Offset(6, 12), radius: 3)),
    Path()..addOval(Rect.fromCircle(center: const Offset(18, 19), radius: 3)),
    Path()
      ..moveTo(8.59, 13.51)
      ..lineTo(15.42, 17.49),
    Path()
      ..moveTo(15.41, 6.51)
      ..lineTo(8.59, 10.49),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Nodes converge';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.scale(1, 1 - 0.23 * pulse);
    canvas.translate(-12.0, -12.0);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
