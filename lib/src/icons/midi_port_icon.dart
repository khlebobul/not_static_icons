import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class MidiPortIcon extends DrawIconBase {
  const MidiPortIcon({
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
      ..moveTo(12, 18)
      ..lineTo(12.01, 18),
    Path()
      ..moveTo(15, 2.458)
      ..lineTo(15, 5)
      ..arcToPoint(const Offset(14, 6), radius: const Radius.circular(1))
      ..lineTo(10, 6)
      ..arcToPoint(const Offset(9, 5), radius: const Radius.circular(1))
      ..lineTo(9, 2.458),
    Path()
      ..moveTo(16, 16)
      ..lineTo(16.01, 16),
    Path()
      ..moveTo(18, 12)
      ..lineTo(18.01, 12),
    Path()
      ..moveTo(6, 12)
      ..lineTo(6.01, 12),
    Path()
      ..moveTo(8, 16)
      ..lineTo(8.01, 16),
    Path()..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 10)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Contacts turn inside the port';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final wave = iconWave(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.save();
    canvas.translate(12, 12);
    canvas.rotate(0.45 * wave);
    canvas.translate(-12, -12);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.restore();
  }
}
