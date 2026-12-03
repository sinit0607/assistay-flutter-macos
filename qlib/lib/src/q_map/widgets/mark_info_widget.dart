import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';

class MarkerInfoWidget extends QStatelessWidget {
  final String name;
  final String tooltip;

  const MarkerInfoWidget({super.key, required this.name, required this.tooltip});

  @override
  Widget buildWidget(BuildContext context,QPseudoStateStyle activeState) {
    const arrowHeight = 7.0;
    const borderRadius = 10.0;

    return PhysicalShape(
      clipper: BubbleClipper(arrowHeight: arrowHeight, borderRadius: borderRadius),
      elevation: 6,
      color: Colors.white,
      shadowColor: Colors.black.withValues(alpha: 0.2),
      child: Container(
        padding: const EdgeInsets.only(left: 14, top: 10, right: 14, bottom: 10 + arrowHeight),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              name.isNotEmpty ? name : 'Marker',
              style: const TextStyle(
                color: Color(0xFF222222),
                fontWeight: FontWeight.w500,
                fontSize: 13,
                height: 1.2,
              ),
              textAlign: TextAlign.center,
            ),
            if (tooltip.isNotEmpty) ...[
              const SizedBox(height: 3),
              Text(
                tooltip,
                style: const TextStyle(
                  color: Color(0xFF666666),
                  fontSize: 11,
                  height: 1.2,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class BubbleClipper extends CustomClipper<Path> {
  final double arrowHeight;
  final double borderRadius;

  BubbleClipper({this.arrowHeight = 6.0, this.borderRadius = 6.0});

  @override
  Path getClip(Size size) {
    final path = Path();
    final rect = Rect.fromLTWH(0, 0, size.width, size.height - arrowHeight);

    // Rounded rectangle body
    path.addRRect(RRect.fromRectAndRadius(rect, Radius.circular(borderRadius)));

    // Triangle pointer at the bottom center
    final centerX = size.width / 2;
    path.moveTo(centerX - 6, size.height - arrowHeight);
    path.lineTo(centerX, size.height);
    path.lineTo(centerX + 6, size.height - arrowHeight);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
