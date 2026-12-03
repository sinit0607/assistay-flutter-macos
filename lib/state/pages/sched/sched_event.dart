part of 'sched_bloc.dart';


abstract class SchedEvent extends Equatable {
const SchedEvent();

@override
List<Object?> get props => [];
  }


    class SchedCurrentSceneEvent extends SchedEvent {
    final Scene? value;

    const SchedCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

