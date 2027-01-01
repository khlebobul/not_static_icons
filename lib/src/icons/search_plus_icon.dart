import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class SearchPlusIcon extends DrawIconBase {
  const SearchPlusIcon({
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
      ..moveTo(15, 6)
      ..lineTo(21, 6),
    Path()
      ..moveTo(18, 3)
      ..lineTo(18, 9),
    Path()
      ..moveTo(18.766, 12.926)
      ..arcToPoint(const Offset(12.247, 3.098),
          radius: const Radius.circular(8), largeArc: true),
    Path()
      ..moveTo(21, 21)
      ..lineTo(16.66, 16.66),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Plus turns';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(18.0, 6.0);
    canvas.rotate(1.57 * pulse);
    canvas.translate(-18.0, -6.0);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.restore();
  }
}
