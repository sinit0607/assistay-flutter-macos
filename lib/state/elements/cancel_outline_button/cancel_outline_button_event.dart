part of 'cancel_outline_button_bloc.dart';


abstract class CancelOutlineButtonEvent extends Equatable {
const CancelOutlineButtonEvent();

@override
List<Object?> get props => [];
  }


    class CancelOutlineButtonCurrentSceneEvent extends CancelOutlineButtonEvent {
    final Scene? value;

    const CancelOutlineButtonCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

