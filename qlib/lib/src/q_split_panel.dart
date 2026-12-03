import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';
import 'package:qlib/src/utils/q_widget.dart';
import 'package:qlib/src/utils/q_widget_utils.dart';

class QSplitPanel extends QStatefulWidget {
  final List<Widget> children;

  const QSplitPanel({
    super.key,
    required this.children,
    super.actions,
    super.pseudoState,
  });

  @override
  State<QSplitPanel> createState() => _QSplitPanelState();
}

class _QSplitPanelState extends QState<QSplitPanel> {
  double _ratio = 0.5;

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    Widget content;
    if (widget.children.length != 2) {
      content = Column(
        children: widget.children,
      );
    } else {
      content = LayoutBuilder(
        builder: (context, constraints) {
          final double totalWidth = constraints.maxWidth;
          final double dividerWidth = 16.0;
          
          double leftWidth = (totalWidth * _ratio) - (dividerWidth / 2);
          double rightWidth = totalWidth - leftWidth - dividerWidth;
          
          if (leftWidth < 0) {
             leftWidth = 0;
             rightWidth = totalWidth - dividerWidth;
          }
          if (rightWidth < 0) {
             rightWidth = 0;
             leftWidth = totalWidth - dividerWidth;
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: leftWidth,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300, width: 1.0),
                  ),
                  child: widget.children[0],
                ),
              ),
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onHorizontalDragUpdate: (details) {
                  setState(() {
                    _ratio += details.delta.dx / totalWidth;
                    if (_ratio < 0.05) _ratio = 0.05;
                    if (_ratio > 0.95) _ratio = 0.95;
                  });
                },
                child: MouseRegion(
                  cursor: SystemMouseCursors.resizeColumn,
                  child: Container(
                    width: dividerWidth,
                    color: Colors.transparent,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 2,
                          color: Colors.blue,
                        ),
                        Container(
                          width: 16,
                          height: 24,
                          color: Colors.white,
                          child: CustomPaint(
                            painter: _DragHandlePainter(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: rightWidth,
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300, width: 1.0),
                  ),
                  child: widget.children[1],
                ),
              ),
            ],
          );
        },
      );
    }

    return QAnimation(
      animation: activeState.animation,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = getSizeValue(
            activeState.dimension?.width,
            context: context,
            parentSize: constraints.maxWidth,
          );
          final height = getSizeValue(
            activeState.dimension?.height,
            context: context,
            parentSize: constraints.maxHeight,
          );
          final boxConstraints = getConstraints(
            minHeight: activeState.dimension?.minHeight,
            maxHeight: activeState.dimension?.maxHeight,
            minWidth: activeState.dimension?.minWidth,
            maxWidth: activeState.dimension?.maxWidth,
            context: context,
            constraints: constraints,
          );
          final boxPadding = getPadding(
            paddingLeft: activeState.spacing?.paddingLeft,
            paddingRight: activeState.spacing?.paddingRight,
            paddingTop: activeState.spacing?.paddingTop,
            paddingBottom: activeState.spacing?.paddingBottom,
            context: context,
          );
          final boxMargin = getMargin(
            marginLeft: activeState.spacing?.marginLeft,
            marginRight: activeState.spacing?.marginRight,
            marginTop: activeState.spacing?.marginTop,
            marginBottom: activeState.spacing?.marginBottom,
            context: context,
          );
          final boxDecoration = getDecoration(
            dimension: activeState.dimension,
            background: activeState.background,
            decoration: activeState.decoration,
            context: context,
          );

          return Container(
            width: width,
            height: height,
            constraints: boxConstraints,
            padding: boxPadding,
            margin: boxMargin,
            decoration: boxDecoration,
            child: content,
          );
        },
      ),
    );
  }
}

class _DragHandlePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.grey.shade600;
    
    // Left triangle (pointing left)
    final pathLeft = Path();
    pathLeft.moveTo(size.width / 2 - 5, size.height / 2); // Point on the left
    pathLeft.lineTo(size.width / 2 - 1, size.height / 2 - 4); // Flat side on the right
    pathLeft.lineTo(size.width / 2 - 1, size.height / 2 + 4);
    pathLeft.close();
    canvas.drawPath(pathLeft, paint);
    
    // Right triangle (pointing right)
    final pathRight = Path();
    pathRight.moveTo(size.width / 2 + 5, size.height / 2); // Point on the right
    pathRight.lineTo(size.width / 2 + 1, size.height / 2 - 4); // Flat side on the left
    pathRight.lineTo(size.width / 2 + 1, size.height / 2 + 4);
    pathRight.close();
    canvas.drawPath(pathRight, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
