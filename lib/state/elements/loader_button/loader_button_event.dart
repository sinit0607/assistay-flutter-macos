part of 'loader_button_bloc.dart';


abstract class LoaderButtonEvent extends Equatable {
const LoaderButtonEvent();

@override
List<Object?> get props => [];
  }


    class LoaderButtonCurrentSceneEvent extends LoaderButtonEvent {
    final Scene? value;

    const LoaderButtonCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

