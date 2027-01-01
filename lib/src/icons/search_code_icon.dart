import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SearchCodeIcon extends DrawIconBase {
  const SearchCodeIcon({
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
      ..moveTo(13, 13.5)
      ..lineTo(15, 11)
      ..lineTo(13, 8.5),
    Path()
      ..moveTo(21, 21)
      ..lineTo(16.7, 16.7),
    Path()
      ..moveTo(9, 8.5)
      ..lineTo(7, 11)
      ..lineTo(9, 13.5),
    Path()..addOval(Rect.fromCircle(center: const Offset(11, 11), radius: 8)),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Brackets spread';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(11.0, 11.0);
    canvas.scale(1 + 0.23 * pulse, 1);
    canvas.translate(-11.0, -11.0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.restore();
  }
}
