part of 'no_request_bloc.dart';


abstract class NoRequestEvent extends Equatable {
const NoRequestEvent();

@override
List<Object?> get props => [];
  }


    class NoRequestCurrentSceneEvent extends NoRequestEvent {
    final Scene? value;

    const NoRequestCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

