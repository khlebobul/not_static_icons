import 'package:flutter/widgets.dart';

import '../core/draw_icon_base.dart';

class ScanBarcodeIcon extends DrawIconBase {
  const ScanBarcodeIcon({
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
      ..moveTo(3, 7)
      ..lineTo(3, 5)
      ..arcToPoint(const Offset(5, 3), radius: const Radius.circular(2))
      ..lineTo(7, 3),
    Path()
      ..moveTo(17, 3)
      ..lineTo(19, 3)
      ..arcToPoint(const Offset(21, 5), radius: const Radius.circular(2))
      ..lineTo(21, 7),
    Path()
      ..moveTo(21, 17)
      ..lineTo(21, 19)
      ..arcToPoint(const Offset(19, 21), radius: const Radius.circular(2))
      ..lineTo(17, 21),
    Path()
      ..moveTo(7, 21)
      ..lineTo(5, 21)
      ..arcToPoint(const Offset(3, 19), radius: const Radius.circular(2))
      ..lineTo(3, 17),
    Path()
      ..moveTo(8, 7)
      ..lineTo(8, 17),
    Path()
      ..moveTo(12, 7)
      ..lineTo(12, 17),
    Path()
      ..moveTo(17, 7)
      ..lineTo(17, 17),
  ];

  @override
  List<Path> get paths => _paths.map(Path.from).toList();

  @override
  String get animationDescription => 'Barcode shifts';

  @override
  void paintIcon(Canvas canvas, Paint paint, double animationValue) {
    final pulse = iconPulse(animationValue);
    canvas.drawPath(_paths[0], paint);
    canvas.drawPath(_paths[1], paint);
    canvas.drawPath(_paths[2], paint);
    canvas.drawPath(_paths[3], paint);
    canvas.save();
    canvas.translate(1.5 * pulse, 0);
    canvas.drawPath(_paths[4], paint);
    canvas.drawPath(_paths[5], paint);
    canvas.drawPath(_paths[6], paint);
    canvas.restore();
  }
}
