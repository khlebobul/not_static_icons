import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class FileTextSparklesIcon extends DrawIconBase {
  const FileTextSparklesIcon({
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
      ..moveTo(10, 9)
      ..lineTo(8, 9),
    Path()
      ..moveTo(12.536, 22)
      ..lineTo(6, 22)
      ..arcToPoint(const Offset(4, 20), radius: const Radius.circular(2))
      ..lineTo(4, 4)
      ..arcToPoint(const Offset(6, 2), radius: const Radius.circular(2))
      ..lineTo(14, 2),
    Path()
      ..moveTo(13.5, 17)
      ..lineTo(8, 17),
    Path()
      ..moveTo(15, 8)
      ..arcToPoint(const Offset(14, 7), radius: const Radius.circular(1))
      ..lineTo(14, 2)
      ..arcToPoint(const Offset(15.704, 2.706),
          radius: const Radius.circular(2.4))
      ..lineTo(19.292, 6.294)
      ..arcToPoint(const Offset(20, 8), radius: const Radius.circular(2.4))
      ..close(),
    Path()
      ..moveTo(16, 13)
      ..lineTo(8, 13),
    Path()
      ..moveTo(18, 22)
      ..lineTo(18, 18),
    Path()
      ..moveTo(20, 20)
      ..lineTo(16, 20),
    Path()
      ..moveTo(20, 8)
      ..lineTo(20, 9.127),
    Path()
      ..moveTo(21, 13)
      ..lineTo(21, 15),
    Path()
      ..moveTo(22, 14)
      ..lineTo(20, 14),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Stars twinkle beside the text';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.save();
    canvas.translate(18, 20);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-18, -20);
    canvas.translate(18, 20);
    canvas.scale(1 - .35 * pulse);
    canvas.translate(-18, -20);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(21, 14);
    canvas.rotate(-1.57 * pulse);
    canvas.translate(-21, -14);
    canvas.translate(21, 14);
    canvas.scale(1 + 0.32 * pulse);
    canvas.translate(-21, -14);
    canvas.drawPath(_paths[8], paint);
    canvas.drawPath(_paths[9], paint);
    canvas.restore();
  }
}
