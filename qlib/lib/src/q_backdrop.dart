import 'package:flutter/material.dart';
import 'package:qlib/qlib.dart';
import 'package:qlib/src/q_carousel/utils/carousel_index_provider.dart';
import 'utils/q_widget.dart';
import 'utils/q_widget_utils.dart';
import 'q_slider/utils/carousel_controller.dart';

class QBackDrop extends QStatelessWidget {
  final QWidget? carouselWidget;
  final QWidget? leftWidget;
  final QWidget? rightWidget;
  final QWidget? closeWidget;

  const QBackDrop({
    super.key,
    super.pseudoState,
    this.carouselWidget,
    this.leftWidget,
    this.rightWidget,
    this.closeWidget,
    super.actions,
  });

  @override
  Widget buildWidget(BuildContext context, QPseudoStateStyle activeState) {
    return _QBackDropStateful(
      carouselWidget: carouselWidget,
      leftWidget: leftWidget,
      rightWidget: rightWidget,
      closeWidget: closeWidget,
      dimension: activeState.dimension,
      background: activeState.background,
      decoration: activeState.decoration,
      position: activeState.position,
      layout: activeState.layout,
    );
  }
}

class _QBackDropStateful extends StatefulWidget {
  final QWidget? carouselWidget;
  final QWidget? leftWidget;
  final QWidget? rightWidget;
  final QWidget? closeWidget;

  final QDimension? dimension;
  final QBackground? background;
  final QDecoration? decoration;
  final QPosition? position;
  final QLayout? layout;

  const _QBackDropStateful({
    this.carouselWidget,
    this.leftWidget,
    this.rightWidget,
    this.closeWidget,
    this.dimension,
    this.background,
    this.decoration,
    this.position,
    this.layout,
  });

  @override
  State<_QBackDropStateful> createState() => _QBackDropStatefulState();
}

class _QBackDropStatefulState extends State<_QBackDropStateful> {
  late CarouselControllerImpl _controller;
  bool _isInit = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInit) {
      // Use the provider controller if available, otherwise fallback to local
      _controller = CarouselControllerProvider.of(context)?.carouselController ?? CarouselControllerImpl();
      _isInit = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return CarouselControllerProvider(
      carouselController: _controller,
      child: LayoutBuilder(
          builder: (context, constraints) {
            final width = getSizeValue(widget.dimension?.width, context: context, parentSize: constraints.maxWidth);
            final height = getSizeValue(widget.dimension?.height, context: context, parentSize: constraints.maxHeight);

            return Container(
              width: width,
              height: height,
              decoration: getDecoration(
                dimension: widget.dimension,
                background: widget.background,
                decoration: widget.decoration,
                context: context,
              ),
              child: Stack(
                children: [
                  Center(
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        if (widget.carouselWidget != null)
                          widget.carouselWidget is QCarousel
                              ? (widget.carouselWidget as QCarousel).copyWith(
                            closeWidget: widget.closeWidget,
                          )
                              : widget.carouselWidget!,
                        if (widget.closeWidget != null && widget.carouselWidget is! QCarousel)
                          Positioned(
                            top: 10,
                            right: 10,
                            child: GestureDetector(
                              onTap: () => Navigator.of(context).pop(),
                              child: widget.closeWidget!,
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (widget.leftWidget != null)
                    Positioned.fill(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: GestureDetector(
                          onTap: () => _controller.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 20),
                            child: widget.leftWidget!,
                          ),
                        ),
                      ),
                    ),
                  if (widget.rightWidget != null)
                    Positioned.fill(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: () => _controller.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut),
                          child: Padding(
                              padding: const EdgeInsets.only(right: 20),
                              child: widget.rightWidget!),
                        ),
                      ),
                    ),
                ],
              ),
            );
          }
      ),
    );
  }
}
