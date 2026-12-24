import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class IdCardLanyardIcon extends DrawIconBase {
  const IdCardLanyardIcon({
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
      ..moveTo(13.5, 8)
      ..lineTo(10.5, 8),
    Path()
      ..moveTo(15, 2)
      ..lineTo(14, 4)
      ..lineTo(17, 4)
      ..arcToPoint(const Offset(19, 6), radius: const Radius.circular(2))
      ..lineTo(19, 20)
      ..arcToPoint(const Offset(17, 22), radius: const Radius.circular(2))
      ..lineTo(7, 22)
      ..arcToPoint(const Offset(5, 20), radius: const Radius.circular(2))
      ..lineTo(5, 6)
      ..arcToPoint(const Offset(7, 4), radius: const Radius.circular(2))
      ..lineTo(10, 4),
    Path()
      ..moveTo(16, 22)
      ..arcToPoint(const Offset(8, 22),
          radius: const Radius.circular(4), clockwise: false),
    Path()
      ..moveTo(9, 2)
      ..lineTo(12, 8),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 15), radius: 3)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Badge swings from its strap';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.save();
    canvas.translate(12, 3);
    canvas.rotate(0.13 * wave);
    canvas.translate(-12, -3);
    drawIconPaths(canvas, paint, _paths);
    canvas.restore();
  }
}
