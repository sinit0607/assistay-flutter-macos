import 'package:flutter/material.dart';

import '../../qlib.dart';
import 'custom_video_player.dart';

class QVideo extends QStatelessWidget {
  final String? widgetId;
  const QVideo({
    super.key,
    super.actions,
    super.pseudoState,
    this.widgetId,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    final style = activeState.qVideoStyle;
    final url = style?.url;
    final autoPlay = getBool(style?.autoPlayOrRender);
    final loop = getBool(style?.loop);
    final showControls = getBool(style?.playerTool);
    // Browser autoplay policy blocks a video that carries audio, so an
    // autoplaying video that isn't explicitly unmuted has to start silent or it
    // never starts at all. An explicit CMS choice still wins.
    final muted = getBool(style?.muted) ?? (autoPlay ?? false);

    return QAnimation(
      animation: activeState.animation,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Container(
            width: getSizeValue(
              style?.width ?? activeState.dimension?.width,
              context: context,
              parentSize: constraints.maxWidth,
            ),
            height: getSizeValue(
              style?.height ?? activeState.dimension?.height,
              context: context,
              parentSize: constraints.maxHeight,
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
            child: CustomVideoPlayer(
              key: widgetId != null && widgetId!.isNotEmpty
                  ? ValueKey('cvp_$widgetId')
                  : null,
              widgetId: widgetId,
              aspectRatio:
                  getSizeValue(style?.aspectRatio, context: context) ??
                      16 / 9,
              // These MUST pass the same parentSize as the Container above.
              // getSizeValue defaults parentSize to 0.0, so omitting it turned a
              // background video's `width/height: "100%"` into 0.0 and the player
              // was laid out inside SizedBox(0, 0) — it loaded and played, but
              // occupied no space, so the hero section just showed as blank.
              height: getSizeValue(
                style?.height ?? activeState.dimension?.height,
                context: context,
                parentSize: constraints.maxHeight,
              ),
              width: getSizeValue(
                style?.width ?? activeState.dimension?.width,
                context: context,
                parentSize: constraints.maxWidth,
              ),
              videoUrl: url,
              autoPlay: autoPlay ?? false,
              looping: loop ?? false,
              showControls: showControls ?? false,
              muted: muted,
            ),
          );
        },
      ),
    );
  }
}
