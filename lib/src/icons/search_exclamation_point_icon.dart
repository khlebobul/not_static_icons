import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SearchExclamationPointIcon extends DrawIconBase {
  const SearchExclamationPointIcon({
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
    Path()..addOval(Rect.fromCircle(center: const Offset(11, 11), radius: 8)),
    Path()
      ..moveTo(21, 21)
      ..lineTo(16.7, 16.7),
    Path()
      ..moveTo(11, 7)
      ..lineTo(11, 11),
    Path()
      ..moveTo(11, 15)
      ..lineTo(11.01, 15),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Exclamation mark lifts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.save();
    canvas.translate(0, -1.5 * pulse);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.restore();
  }
}
