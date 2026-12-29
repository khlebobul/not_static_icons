import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MessageSquareDashedIcon extends DrawIconBase {
  const MessageSquareDashedIcon({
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
      ..moveTo(14, 3)
      ..lineTo(16, 3),
    Path()
      ..moveTo(16, 19)
      ..lineTo(14, 19),
    Path()
      ..moveTo(2, 12)
      ..lineTo(2, 10),
    Path()
      ..moveTo(2, 16)
      ..lineTo(2, 21.286)
      ..arcToPoint(const Offset(3.212, 21.788),
          radius: const Radius.circular(0.71), clockwise: false)
      ..lineTo(4.361, 20.639),
    Path()
      ..moveTo(20, 19)
      ..arcToPoint(const Offset(22, 17),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(22, 16),
    Path()
      ..moveTo(22, 10)
      ..lineTo(22, 12),
    Path()
      ..moveTo(22, 6)
      ..lineTo(22, 5)
      ..arcToPoint(const Offset(20, 3),
          radius: const Radius.circular(2), clockwise: false),
    Path()
      ..moveTo(4, 3)
      ..arcToPoint(const Offset(2, 5),
          radius: const Radius.circular(2), clockwise: false)
      ..lineTo(2, 6),
    Path()
      ..moveTo(8, 19)
      ..lineTo(10, 19),
    Path()
      ..moveTo(8, 3)
      ..lineTo(10, 3),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Speech bubble contracts toward its tail';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.save();
    canvas.translate(3, 21);
    canvas.scale(1 - 0.14 * pulse);
    canvas.translate(-3, -21);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
