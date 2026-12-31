import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class RssIcon extends DrawIconBase {
  const RssIcon({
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
      ..moveTo(4, 11)
      ..arcToPoint(const Offset(13, 20), radius: const Radius.circular(9)),
    Path()
      ..moveTo(4, 4)
      ..arcToPoint(const Offset(20, 20), radius: const Radius.circular(16)),
    Path()..addOval(Rect.fromCircle(center: const Offset(5, 19), radius: 1)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Broadcast waves contract';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(4, 20);
    canvas.scale(1 - 0.26 * pulse);
    canvas.translate(-4, -20);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
