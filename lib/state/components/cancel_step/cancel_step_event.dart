part of 'cancel_step_bloc.dart';


abstract class CancelStepEvent extends Equatable {
const CancelStepEvent();

@override
List<Object?> get props => [];
  }


    class CancelStepCurrentSceneEvent extends CancelStepEvent {
    final Scene? value;

    const CancelStepCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

