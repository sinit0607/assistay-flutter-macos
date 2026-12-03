import 'package:flutter/material.dart';
import 'package:qlib/src/q_slider/utils/carousel_slider.dart';
import 'package:qlib/src/q_slider/utils/carousel_controller.dart';

class CarouselIndexProvider extends InheritedWidget {
  final int initialIndex;

  const CarouselIndexProvider({
    Key? key,
    required this.initialIndex,
    required Widget child,
  }) : super(key: key, child: child);

  static CarouselIndexProvider? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<CarouselIndexProvider>();
  }

  @override
  bool updateShouldNotify(CarouselIndexProvider oldWidget) {
    return initialIndex != oldWidget.initialIndex;
  }
}



class CarouselControllerProvider extends InheritedWidget {
  final CarouselControllerImpl carouselController;

  const CarouselControllerProvider({
    Key? key,
    required this.carouselController,
    required Widget child,
  }) : super(key: key, child: child);

  static CarouselControllerProvider? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<CarouselControllerProvider>();
  }

  @override
  bool updateShouldNotify(CarouselControllerProvider oldWidget) {
    return carouselController != oldWidget.carouselController;
  }
}
