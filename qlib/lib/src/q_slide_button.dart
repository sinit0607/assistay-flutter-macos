import 'package:flutter/material.dart' hide Decoration;
import 'package:qlib/qlib.dart';
import 'package:qlib/src/reusable/q_animations.dart';

class QSlideButton extends QStatelessWidget {
  final List<Widget>? children;
  final VoidCallback? onSlideCompleted;

  const QSlideButton({
    super.key,
    this.children,
    this.onSlideCompleted,
    super.actions,
    super.pseudoState,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return QAnimation(
      animation: activeState.animation,
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Extract exact dimensions to bound the drag gesture
          double containerWidth = getSizeValue(activeState.dimension?.width, context: context, parentSize: constraints.maxWidth) ?? constraints.maxWidth;
          if (containerWidth.isInfinite) containerWidth = 300.0; // Fallback
          double containerHeight = getSizeValue(activeState.dimension?.height, context: context, parentSize: constraints.maxHeight) ?? 60.0;

          return Container(
            alignment: activeState.textStyle?.textAlign != null ? getAlignment(activeState.textStyle!.textAlign) : Alignment.center,
            width: containerWidth,
            height: containerHeight,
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
            child: _SlideToActWidget(
              width: containerWidth,
              height: containerHeight,
              onSlideCompleted: onSlideCompleted ?? () {
                // Trigger any attached QActions or standard behavior here
              },
              children: children ?? [],
            ),
          );
        },
      ),
    );
  }
}

class _SlideToActWidget extends StatefulWidget {
  final double width;
  final double height;
  final List<Widget> children;
  final VoidCallback onSlideCompleted;

  const _SlideToActWidget({
    required this.width,
    required this.height,
    required this.children,
    required this.onSlideCompleted,
  });

  @override
  _SlideToActWidgetState createState() => _SlideToActWidgetState();
}

class _SlideToActWidgetState extends State<_SlideToActWidget> {
  double _dragOffset = 0.0;
  bool _isCompleted = false;
  bool _isDragging = false; // Tracks if the user is actively dragging

  @override
  Widget build(BuildContext context) {
    // Assuming first child is the draggable thumb and second child is the background content (like text)
    Widget thumbChild = widget.children.isNotEmpty ? widget.children[0] : const SizedBox();
    Widget backgroundChild = widget.children.length > 1 ? widget.children[1] : const SizedBox();

    double maxDrag = widget.width - widget.height;
    if (maxDrag < 0) maxDrag = 0;
    
    // Calculate fading opacity for the background text like iOS (fades out as you slide)
    double currentOpacity = 1.0 - (_dragOffset / maxDrag);
    if (currentOpacity < 0.0) currentOpacity = 0.0;
    if (currentOpacity > 1.0) currentOpacity = 1.0;
    if (maxDrag == 0) currentOpacity = 1.0;

    return GestureDetector(
      onHorizontalDragStart: (details) {
        if (_isCompleted) return;
        setState(() {
          _isDragging = true;
        });
      },
      onHorizontalDragUpdate: (details) {
        if (_isCompleted) return;
        setState(() {
          _dragOffset += details.delta.dx;
          if (_dragOffset < 0) _dragOffset = 0;
          if (_dragOffset > maxDrag) {
            _dragOffset = maxDrag;
          }
        });
      },
      onHorizontalDragEnd: (details) {
        if (_isCompleted) return;
        
        setState(() {
          _isDragging = false;
        });

        if (_dragOffset >= maxDrag - 10) {
          setState(() {
            _dragOffset = maxDrag;
            _isCompleted = true;
          });
          widget.onSlideCompleted();
        } else {
          setState(() {
            _dragOffset = 0.0; // Snap back smoothly via AnimatedPositioned
          });
        }
      },
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          // Render the background stuff (text etc.) fading out as it slides
          Center(
            child: Opacity(
              opacity: currentOpacity,
              child: backgroundChild,
            ),
          ),
          // Render the draggable thumb with animation when snapping back
          AnimatedPositioned(
            duration: _isDragging ? Duration.zero : const Duration(milliseconds: 300),
            curve: Curves.easeOutBack,
            left: _dragOffset,
            child: thumbChild,
          ),
        ],
      ),
    );
  }
}
