part of 'loader_bloc.dart';


abstract class LoaderEvent extends Equatable {
const LoaderEvent();

@override
List<Object?> get props => [];
  }


    class LoaderCurrentSceneEvent extends LoaderEvent {
    final Scene? value;

    const LoaderCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

