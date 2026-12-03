import 'package:flutter/material.dart';

class QPieTooltip extends StatelessWidget {
  final String title;
  final double value;
  final double percentage;
  final Color color;
  final Offset position;
  final bool showTooltip;
  final TextStyle? tooltipTextStyle;
  final Color? tooltipBackgroundColor;
  final double? tooltipBorderRadius;
  final bool? showShadow;

  const QPieTooltip({
    super.key,
    required this.title,
    required this.value,
    required this.percentage,
    required this.color,
    required this.position,
    this.showTooltip = true,
    this.tooltipTextStyle,
    this.tooltipBackgroundColor,
    this.tooltipBorderRadius,
    this.showShadow,
  });

  @override
  Widget build(BuildContext context) {
    if (!showTooltip) return const SizedBox.shrink();

    final textStyle =
        tooltipTextStyle ?? const TextStyle(color: Colors.white, fontSize: 12);
    final bgColor = tooltipBackgroundColor ?? const Color(0xFF1976D2);
    final borderRadius = tooltipBorderRadius ?? 8.0;
    final hasShadow = showShadow ?? true;

    return Material(
      elevation: hasShadow ? 8 : 0,
      borderRadius: BorderRadius.circular(borderRadius),
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(
            color: bgColor.withOpacity(0.3),
            width: 1,
          ),
          boxShadow: hasShadow
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: textStyle.color?.withOpacity(0.5) ??
                          Colors.white.withOpacity(0.5),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: textStyle.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: (textStyle.fontSize ?? 12) + 1,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Value: ${value.toStringAsFixed(1)}',
              style: textStyle.copyWith(
                color: (textStyle.color ?? Colors.white).withOpacity(0.9),
              ),
            ),
            Text(
              'Percentage: ${percentage.toStringAsFixed(1)}%',
              style: textStyle.copyWith(
                color: (textStyle.color ?? Colors.white).withOpacity(0.9),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
