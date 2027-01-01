import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SearchCheckIcon extends DrawIconBase {
  const SearchCheckIcon({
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
      ..moveTo(8, 11)
      ..lineTo(10, 13)
      ..lineTo(14, 9),
    Path()..addOval(Rect.fromCircle(center: const Offset(11, 11), radius: 8)),
    Path()
      ..moveTo(21, 21)
      ..lineTo(16.7, 16.7),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Check mark pulses';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.save();
    canvas.translate(11.0, 11.0);
    canvas.scale(1 + 0.28 * pulse);
    canvas.translate(-11.0, -11.0);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
