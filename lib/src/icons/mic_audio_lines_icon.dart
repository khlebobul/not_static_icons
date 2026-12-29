import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MicAudioLinesIcon extends DrawIconBase {
  const MicAudioLinesIcon({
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
      ..moveTo(10, 3)
      ..lineTo(10, 5.341),
    Path()
      ..moveTo(12, 17)
      ..lineTo(12, 21),
    Path()
      ..moveTo(14, 5)
      ..lineTo(14, 5.341),
    Path()
      ..moveTo(18, 5)
      ..lineTo(18, 18),
    Path()
      ..moveTo(2, 10)
      ..lineTo(2, 13),
    Path()
      ..moveTo(22, 10)
      ..lineTo(22, 13),
    Path()
      ..moveTo(6, 6)
      ..lineTo(6, 17),
    Path()
      ..moveTo(9, 21)
      ..lineTo(15, 21),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(10, 9, 4, 8), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Audio levels rise and fall';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[7], paint);
    canvas.drawPath(_paths[8], paint);
    canvas.save();
    canvas.translate(0, 11.5);
    canvas.scale(1, 1 - 0.57 * pulse);
    canvas.translate(0, -11.5);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.restore();
    canvas.save();
    canvas.translate(12, 11.5);
    canvas.scale(1, 1 + 1.4 * pulse);
    canvas.translate(-12, -11.5);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
