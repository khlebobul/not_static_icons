import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SquareScissorsIcon extends DrawIconBase {
  const SquareScissorsIcon({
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
      ..moveTo(17, 17)
      ..lineTo(14.82, 14.82),
    Path()
      ..moveTo(9.56, 14.44)
      ..lineTo(17, 7),
    Path()
      ..moveTo(9.56, 9.56)
      ..lineTo(12, 12),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(8.5, 15.5), radius: 1.5)),
    Path()
      ..addOval(Rect.fromCircle(center: const Offset(8.5, 8.5), radius: 1.5)),
    Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(3, 3, 18, 18), const Radius.circular(2))),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Scissors rock';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[5], paint);
    canvas.save();
    canvas.translate(12.0, 12.0);
    canvas.rotate(0.27 * wave);
    canvas.translate(-12.0, -12.0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.restore();
  }
}
