part of 'test2_bloc.dart';


abstract class Test2Event extends Equatable {
const Test2Event();

@override
List<Object?> get props => [];
  }


    class Test2CurrentSceneEvent extends Test2Event {
    final Scene? value;

    const Test2CurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

