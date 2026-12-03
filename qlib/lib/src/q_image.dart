import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qlib/src/reusable/q_animations.dart';
import 'q_accordion/q_accordion_item.dart';
import 'utils/constants.dart';
import 'utils/q_widget.dart';
import 'utils/q_widget_utils.dart';

class QImage extends QStatelessWidget {
  final String imageUrl;
  final String? fit;
  final String? secondaryIconUrl;
  final String? color;
  final String? aspectRatio;

  const QImage({
    super.key,
    required this.imageUrl,
    this.secondaryIconUrl,
    this.fit,
    this.color,
    this.aspectRatio,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    final accordionScope = AccordionHeaderScope.maybeOf(context);
    final isExpanded = accordionScope?.isExpanded ?? false;

    String effectiveUrl = imageUrl;
    double turns = 0.0;

    if (accordionScope != null) {
      bool isDefaultUp(String? u) =>
          u != null && (u.contains('up_arrow.svg') || u.contains('expand_less'));
      bool isDefaultDown(String? u) =>
          u != null && (u.contains('expand_more.svg') || u.contains('down_arrow'));

      final hasPrimary = imageUrl.trim().isNotEmpty && !isDefaultDown(imageUrl);
      final hasCustomSecondary = secondaryIconUrl != null &&
          secondaryIconUrl!.trim().isNotEmpty &&
          !isDefaultUp(secondaryIconUrl);

      if (hasPrimary && hasCustomSecondary) {
        // Rule 2: both provided -> not expanded = primary, expanded = secondary
        effectiveUrl = isExpanded ? secondaryIconUrl! : imageUrl;
        turns = 0.0;
      } else if (hasPrimary && !hasCustomSecondary) {
        // Rule 1: only primary provided -> not expanded = primary, expanded = rotate upside down
        effectiveUrl = imageUrl;
        turns = isExpanded ? 0.5 : 0.0;
      } else {
        // Rule 3: none provided -> default arrow (down when not expanded, up when expanded)
        const defaultDown = 'https://kuick-image-cdn.redoq.host/kuick_studio/version_two/kuick_studio/common/light/expand_more.svg';
        const defaultUp = 'https://kuick-image-cdn.redoq.host/kuick_studio/version_two/kuick_studio/others_link/light/up_arrow.svg';

        final downUrl = imageUrl.trim().isNotEmpty ? imageUrl : defaultDown;
        final upUrl = (secondaryIconUrl != null && secondaryIconUrl!.trim().isNotEmpty) ? secondaryIconUrl! : defaultUp;
        effectiveUrl = isExpanded ? upUrl : downUrl;
        turns = 0.0;
      }
    }

    final hasBackground =
        activeState.background?.bgColor?.trim().isNotEmpty == true ||
        activeState.background?.bgUrl?.trim().isNotEmpty == true ||
        (activeState.background?.colors?.isNotEmpty ?? false);
    if (effectiveUrl.trim().isEmpty) {
      if (accordionScope != null) {
        return AnimatedRotation(
          turns: turns,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          child: Icon(
            isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
            size: 24,
            color: getColor(color, context) ?? Colors.black,
          ),
        );
      }
      // A source-less image can still be a styled CMS box. Keep the outer
      // container so its background, dimensions, and spacing are rendered.
      if (!hasBackground) return const SizedBox.shrink();
    }
    return QAnimation(
        animation: activeState.animation,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isBase64 = effectiveUrl.startsWith('data:image/');
            final cleanUrl = effectiveUrl.split('?').first.split('#').first.toLowerCase();
            final isSvg = cleanUrl.endsWith('.svg') ||
                effectiveUrl.startsWith('data:image/svg+xml') ||
                (effectiveUrl.contains('placehold.co') &&
                    !cleanUrl.endsWith('.png') &&
                    !cleanUrl.endsWith('.jpg') &&
                    !cleanUrl.endsWith('.jpeg') &&
                    !cleanUrl.endsWith('.webp') &&
                    !cleanUrl.endsWith('.gif'));

            Uint8List? base64Bytes;
            if (isBase64) {
              try {
                base64Bytes = base64Decode(effectiveUrl.split(',').last);
              } catch (e) {
                // Ignore error
              }
            }

            final isWidthAuto = activeState.dimension?.width == 'auto';
            final isHeightAuto = activeState.dimension?.height == 'auto';
            final isPercentWidth = activeState.dimension?.width?.trim().endsWith('%') ?? false;
            final isPercentHeight = activeState.dimension?.height?.trim().endsWith('%') ?? false;

            final width = isWidthAuto
                ? null
                : (isPercentWidth && constraints.hasTightWidth
                    ? constraints.maxWidth
                    : (getSizeValue(
                        activeState.dimension?.width,
                        context: context,
                        parentSize: constraints.maxWidth,
                      ) ??
                      (constraints.maxWidth.isFinite ? constraints.maxWidth : null)));

            final height = isHeightAuto
                ? null
                : (isPercentHeight && constraints.hasTightHeight
                    ? constraints.maxHeight
                    : (getSizeValue(
                        activeState.dimension?.height,
                        context: context,
                        parentSize: constraints.maxHeight,
                      ) ??
                      (constraints.maxHeight.isFinite ? constraints.maxHeight : null)));

            final svgColor = isSvg ? getColor(color, context) : null;
            final arValue = getSizeValue(aspectRatio, context: context);
            final resolvedAspectRatio = arValue ?? (width != null && height != null ? width / height : null);
            final resolvedFit = activeState.fit ?? fit;

            final minDim = (width != null && height != null)
                ? (width < height ? width : height)
                : (width ?? height ?? 0.0);

            Radius parseCornerRadius(String? value) {
              if (value == null || value.trim().isEmpty || value.trim().toLowerCase() == 'auto') {
                return Radius.zero;
              }
              final size = getSizeValue(value, context: context, parentSize: minDim);
              return (size == null || size <= 0) ? Radius.zero : Radius.circular(size);
            }

            final radiusTopLeft = parseCornerRadius(activeState.decoration?.borderRadiusTopLeft);
            final radiusTopRight = parseCornerRadius(activeState.decoration?.borderRadiusTopRight);
            final radiusBottomLeft = parseCornerRadius(activeState.decoration?.borderRadiusBottomLeft);
            final radiusBottomRight = parseCornerRadius(activeState.decoration?.borderRadiusBottomRight);

            final outerBorderRadius = BorderRadius.only(
              topLeft: radiusTopLeft,
              topRight: radiusTopRight,
              bottomLeft: radiusBottomLeft,
              bottomRight: radiusBottomRight,
            );

            final wTop = getSizeValue(activeState.decoration?.borderWidthTop, context: context) ?? 0.0;
            final wRight = getSizeValue(activeState.decoration?.borderWidthRight, context: context) ?? 0.0;
            final wBottom = getSizeValue(activeState.decoration?.borderWidthBottom, context: context) ?? 0.0;
            final wLeft = getSizeValue(activeState.decoration?.borderWidthLeft, context: context) ?? 0.0;

            final innerBorderRadius = BorderRadius.only(
              topLeft: Radius.circular((radiusTopLeft.x - (wTop > wLeft ? wTop : wLeft)).clamp(0.0, double.infinity)),
              topRight: Radius.circular((radiusTopRight.x - (wTop > wRight ? wTop : wRight)).clamp(0.0, double.infinity)),
              bottomLeft: Radius.circular((radiusBottomLeft.x - (wBottom > wLeft ? wBottom : wLeft)).clamp(0.0, double.infinity)),
              bottomRight: Radius.circular((radiusBottomRight.x - (wBottom > wRight ? wBottom : wRight)).clamp(0.0, double.infinity)),
            );

            final hasBorder = wTop > 0 || wRight > 0 || wBottom > 0 || wLeft > 0;
            final clipRadius = (hasBorder && innerBorderRadius != BorderRadius.zero)
                ? innerBorderRadius
                : outerBorderRadius;

            Widget rawImage;
            if (effectiveUrl.trim().isEmpty) {
              rawImage = const SizedBox.shrink();
            } else if (isSvg) {
              if (isBase64 && base64Bytes != null) {
                rawImage = SvgPicture.memory(
                  base64Bytes,
                  width: width,
                  height: height,
                  fit: getBoxFit(resolvedFit) ?? BoxFit.contain,
                  colorFilter: svgColor != null
                      ? ColorFilter.mode(svgColor, BlendMode.srcIn)
                      : null,
                  placeholderBuilder: (context) => SvgPicture.asset(
                    Constants.imagePlaceHolder,
                    package: Constants.package,
                    fit: getBoxFit(resolvedFit) ?? BoxFit.contain,
                    width: width,
                    height: height,
                  ),
                  errorBuilder: (context, error, stackTrace) =>
                    SvgPicture.asset(
                      Constants.errorImage,
                      package: Constants.package,
                      fit: getBoxFit(resolvedFit) ?? BoxFit.contain,
                      width: width,
                      height: height,
                    ),
                );
              } else {
                rawImage = SvgPicture.network(
                  effectiveUrl,
                  width: width,
                  height: height,
                  fit: getBoxFit(resolvedFit) ?? BoxFit.contain,
                  colorFilter: svgColor != null
                      ? ColorFilter.mode(svgColor, BlendMode.srcIn)
                      : null,
                  placeholderBuilder: (context) => SvgPicture.asset(
                    Constants.imagePlaceHolder,
                    package: Constants.package,
                    fit: getBoxFit(resolvedFit) ?? BoxFit.contain,
                    width: width,
                    height: height,
                  ),
                  errorBuilder: (context, error, stackTrace) =>
                    SvgPicture.asset(
                      Constants.errorImage,
                      package: Constants.package,
                      fit: getBoxFit(resolvedFit) ?? BoxFit.contain,
                      width: width,
                      height: height,
                    ),
                );
              }
            } else {
              if (isBase64 && base64Bytes != null) {
                rawImage = Image.memory(
                  base64Bytes,
                  height: resolvedAspectRatio != null ? null : height,
                  width: resolvedAspectRatio != null ? null : width,
                  fit: getBoxFit(resolvedFit) ?? (resolvedAspectRatio != null ? BoxFit.cover : BoxFit.contain),
                  errorBuilder: (context, error, stackTrace) {
                    return SvgPicture.network(
                      effectiveUrl,
                      width: resolvedAspectRatio != null ? null : width,
                      height: resolvedAspectRatio != null ? null : height,
                      fit: getBoxFit(resolvedFit) ?? (resolvedAspectRatio != null ? BoxFit.cover : BoxFit.contain),
                      placeholderBuilder: (context) => SvgPicture.asset(
                        Constants.imagePlaceHolder,
                        package: Constants.package,
                        fit: getBoxFit(resolvedFit) ?? BoxFit.contain,
                        width: width,
                        height: height,
                      ),
                      errorBuilder: (c, e, s) =>
                          _buildPlaceholderOrErrorOverlay(effectiveUrl, constraints, activeState, resolvedFit),
                    );
                  },
                );
              } else {
                rawImage = Image.network(
                  effectiveUrl,
                  height: resolvedAspectRatio != null ? null : height,
                  width: resolvedAspectRatio != null ? null : width,
                  fit: getBoxFit(resolvedFit) ?? (resolvedAspectRatio != null ? BoxFit.cover : BoxFit.contain),
                  errorBuilder: (context, error, stackTrace) {
                    return SvgPicture.network(
                      effectiveUrl,
                      width: resolvedAspectRatio != null ? null : width,
                      height: resolvedAspectRatio != null ? null : height,
                      fit: getBoxFit(resolvedFit) ?? (resolvedAspectRatio != null ? BoxFit.cover : BoxFit.contain),
                      placeholderBuilder: (context) => SvgPicture.asset(
                        Constants.imagePlaceHolder,
                        package: Constants.package,
                        fit: getBoxFit(resolvedFit) ?? BoxFit.contain,
                        width: width,
                        height: height,
                      ),
                      errorBuilder: (c, e, s) =>
                          _buildPlaceholderOrErrorOverlay(effectiveUrl, constraints, activeState, resolvedFit),
                    );
                  },
                );
              }
            }

            Widget imageContent = resolvedAspectRatio != null
                ? AspectRatio(
                    aspectRatio: resolvedAspectRatio,
                    child: rawImage,
                  )
                : rawImage;

            if (clipRadius != BorderRadius.zero) {
              imageContent = ClipRRect(
                borderRadius: clipRadius,
                clipBehavior: Clip.antiAlias,
                child: imageContent,
              );
            }

            Widget imageWidget = Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: width,
                  height: height,
                  constraints: getConstraints(
                    minHeight: activeState.dimension?.minHeight,
                    maxHeight: activeState.dimension?.maxHeight,
                    minWidth: activeState.dimension?.minWidth,
                    maxWidth: activeState.dimension?.maxWidth,
                    context: context,
                    constraints: constraints,
                  ),
                  padding: getPadding(
                    paddingLeft: activeState.spacing?.paddingLeft,
                    paddingRight: activeState.spacing?.paddingRight,
                    paddingTop: activeState.spacing?.paddingTop,
                    paddingBottom: activeState.spacing?.paddingBottom,
                    context: context,
                  ),
                  margin: getMargin(
                    marginLeft: activeState.spacing?.marginLeft,
                    marginRight: activeState.spacing?.marginRight,
                    marginTop: activeState.spacing?.marginTop,
                    marginBottom: activeState.spacing?.marginBottom,
                    context: context,
                  ),
                  decoration: getDecoration(
                    dimension: activeState.dimension,
                    background: activeState.background,
                    decoration: activeState.decoration,
                    context: context,
                  ),
                  clipBehavior: (outerBorderRadius != BorderRadius.zero)
                      ? Clip.hardEdge
                      : getClipBehavior(activeState.dimension?.overflowType),
                  child: imageContent,
                ),
              ],
            );
            if (turns != 0.0 || accordionScope != null) {
              imageWidget = AnimatedRotation(
                turns: turns,
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                child: imageWidget,
              );
            }
            return imageWidget;
          },
        ));
  }

  Widget _buildPlaceholderOrErrorOverlay(
      String resolvedUrl,
      BoxConstraints constraints,
      QPseudoStateStyle activeState,
      String? resolvedFit,
      ) {
    return FutureBuilder(
      future: _validateImage(resolvedUrl),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SvgPicture.asset(
            Constants.imagePlaceHolder,
            package: Constants.package,
            fit: getBoxFit(resolvedFit) ?? BoxFit.contain,
            width: getSizeValue(
              activeState.dimension?.width,
              context: context,
              parentSize: constraints.maxWidth,
            ),
            height: getSizeValue(
              activeState.dimension?.height,
              context: context,
              parentSize: constraints.maxHeight,
            ),
          );
        } else if (snapshot.hasError) {
          return SvgPicture.asset(
            Constants.errorImage,
            package: Constants.package,
            fit: getBoxFit(resolvedFit) ?? BoxFit.contain,
            width: getSizeValue(
              activeState.dimension?.width,
              context: context,
              parentSize: constraints.maxWidth,
            ),
            height: getSizeValue(
              activeState.dimension?.height,
              context: context,
              parentSize: constraints.maxHeight,
            ),
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  Future<void> _validateImage(String url) async {
    final cleanUrl = url.split('?').first.split('#').first.toLowerCase();
    final isSvg = cleanUrl.endsWith('.svg') ||
        url.startsWith('data:image/svg+xml') ||
        (url.contains('placehold.co') &&
            !cleanUrl.endsWith('.png') &&
            !cleanUrl.endsWith('.jpg') &&
            !cleanUrl.endsWith('.jpeg') &&
            !cleanUrl.endsWith('.webp') &&
            !cleanUrl.endsWith('.gif'));
    if (isSvg) {
      return; // SVGs are handled by SvgPicture, bypass raster ImageProvider validation
    }
    final isBase64 = url.startsWith('data:image/');
    final ImageProvider image = isBase64
        ? MemoryImage(base64Decode(url.split(',').last)) as ImageProvider
        : NetworkImage(url);
    final completer = Completer<void>();
    final stream = image.resolve(const ImageConfiguration());
    late ImageStreamListener listener;
    listener = ImageStreamListener(
          (ImageInfo image, bool synchronousCall) {
        completer.complete();
        stream.removeListener(listener);
      },
      onError: (_, __) {
        completer.completeError('Image failed to load');
        stream.removeListener(listener);
      },
    );
    stream.addListener(listener);
    return completer.future;
  }
}
