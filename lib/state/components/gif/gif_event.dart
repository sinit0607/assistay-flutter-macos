part of 'gif_bloc.dart';


abstract class GifEvent extends Equatable {
const GifEvent();

@override
List<Object?> get props => [];
  }


    class GifCurrentSceneEvent extends GifEvent {
    final Scene? value;

    const GifCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

