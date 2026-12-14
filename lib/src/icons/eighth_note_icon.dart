import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class EighthNoteIcon extends DrawIconBase {
  const EighthNoteIcon({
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
      ..moveTo(19, 6)
      ..lineTo(13.8, 2.1)
      ..arcToPoint(const Offset(13, 2.5),
          radius: const Radius.circular(0.5), clockwise: false)
      ..lineTo(13, 18),
    Path()..addOval(Rect.fromCircle(center: const Offset(9, 18), radius: 4)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Music note bobs';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(0, pulse * 0.45);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
