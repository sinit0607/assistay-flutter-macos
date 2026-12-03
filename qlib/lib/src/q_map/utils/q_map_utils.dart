import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:qlib/qlib.dart';

/// Utility class for QMap containing helper methods for marker icon building.
class QMapUtils {
  /// Builds a marker icon widget based on the provided [MarkerModel].
  /// Supports both default icons and custom URLs (network/assets/SVG).
  static Widget buildMarkerIcon(MarkerModel m, int size, BuildContext context) {
    final s = size.toDouble();
    final c = m.getColorData(context) ?? Colors.red;
    final type = m.markerIconType ?? 'default';
    final url = (type == 'default' ? m.defaultMarkerIcon : m.icon) ?? '';

    // Default icon fallback
    Widget defaultIcon = Icon(Icons.location_on, color: c, size: s);

    if (url.isEmpty) return defaultIcon;

    switch (type.toLowerCase()) {
      case 'network image':
        return Image.network(
          url,
          width: s,
          height: s,
          color: c,
          colorBlendMode: BlendMode.srcIn,
          errorBuilder: (context, error, stackTrace) => defaultIcon,
        );
      case 'assets image':
        return Image.asset(
          url,
          package: 'qlib',
          width: s,
          height: s,
          color: c,
          colorBlendMode: BlendMode.srcIn,
          errorBuilder: (context, error, stackTrace) => defaultIcon,
        );
      case 'network svg':
        return SvgPicture.network(
          url,
          width: s,
          height: s,
          colorFilter: ColorFilter.mode(c, BlendMode.srcIn),
          placeholderBuilder: (context) => defaultIcon,
          errorBuilder: (context, error, stackTrace) => defaultIcon,
        );
      case 'assets svg':
        return SvgPicture.asset(
          url,
          package: 'qlib',
          width: s,
          height: s,
          colorFilter: ColorFilter.mode(c, BlendMode.srcIn),
          placeholderBuilder: (context) => defaultIcon,
          errorBuilder: (context, error, stackTrace) => defaultIcon,
        );
      case 'custom':
      default:
        final isSvg = url.toLowerCase().endsWith('.svg');
        if (url.startsWith('assets/')) {
          return isSvg
              ? SvgPicture.asset(
                  url,
                  package: 'qlib',
                  width: s,
                  height: s,
                  colorFilter: ColorFilter.mode(c, BlendMode.srcIn),
                  errorBuilder: (context, error, stackTrace) => defaultIcon,
                )
              : Image.asset(
                  url,
                  package: 'qlib',
                  width: s,
                  height: s,
                  color: c,
                  colorBlendMode: BlendMode.srcIn,
                  errorBuilder: (context, error, stackTrace) => defaultIcon,
                );
        }
        return isSvg
            ? SvgPicture.network(
                url,
                width: s,
                height: s,
                colorFilter: ColorFilter.mode(c, BlendMode.srcIn),
                errorBuilder: (context, error, stackTrace) => defaultIcon,
              )
            : Image.network(
                url,
                width: s,
                height: s,
                color: c,
                colorBlendMode: BlendMode.srcIn,
                errorBuilder: (context, error, stackTrace) => defaultIcon,
              );
    }
  }
}
