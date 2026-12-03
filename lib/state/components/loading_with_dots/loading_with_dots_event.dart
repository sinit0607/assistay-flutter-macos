part of 'loading_with_dots_bloc.dart';


abstract class LoadingWithDotsEvent extends Equatable {
const LoadingWithDotsEvent();

@override
List<Object?> get props => [];
  }


    class LoadingWithDotsCurrentSceneEvent extends LoadingWithDotsEvent {
    final Scene? value;

    const LoadingWithDotsCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

