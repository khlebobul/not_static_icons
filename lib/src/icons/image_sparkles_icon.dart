import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ImageSparklesIcon extends DrawIconBase {
  const ImageSparklesIcon({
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
      ..moveTo(13, 3)
      ..lineTo(15, 3),
    Path()
      ..moveTo(14, 2)
      ..lineTo(14, 4),
    Path()
      ..moveTo(18, 6)
      ..lineTo(22, 6),
    Path()
      ..moveTo(20, 4)
      ..lineTo(20, 8),
    Path()
      ..moveTo(21, 11.873)
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(9, 3),
    Path()
      ..moveTo(6, 21)
      ..lineTo(15.086, 11.914)
      ..arcToPoint(const Offset(17.914, 11.914),
          radius: const Radius.circular(2))
      ..lineTo(21, 15),
    Path()..addOval(Rect.fromCircle(center: const Offset(9, 9), radius: 2)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Stars twinkle above the photo';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(14, 3);
    canvas.scale(1 - 0.4 * pulse);
    canvas.translate(-14, -3);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(20, 6);
    canvas.rotate(0.65 * wave);
    canvas.translate(-20, -6);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
