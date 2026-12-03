part of 'outline_button_bloc.dart';


abstract class OutlineButtonEvent extends Equatable {
const OutlineButtonEvent();

@override
List<Object?> get props => [];
  }


    class OutlineButtonCurrentSceneEvent extends OutlineButtonEvent {
    final Scene? value;

    const OutlineButtonCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class OutlineButtonCancelRequestEvent extends OutlineButtonEvent {
    final String? value;

    const OutlineButtonCancelRequestEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

