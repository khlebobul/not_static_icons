import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class LibraryIcon extends DrawIconBase {
  const LibraryIcon({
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
      ..moveTo(16, 6)
      ..lineTo(20, 20),
    Path()
      ..moveTo(12, 6)
      ..lineTo(12, 20),
    Path()
      ..moveTo(8, 8)
      ..lineTo(8, 20),
    Path()
      ..moveTo(4, 4)
      ..lineTo(4, 20),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Last book tilts upright';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(20, 20);
    canvas.rotate(0.26 * pulse);
    canvas.translate(-20, -20);
    canvas.drawPath(_paths[0], paint);
    canvas.restore();
  }
}
