part of 'pills_button_bloc.dart';


abstract class PillsButtonEvent extends Equatable {
const PillsButtonEvent();

@override
List<Object?> get props => [];
  }


    class PillsButtonCurrentSceneEvent extends PillsButtonEvent {
    final Scene? value;

    const PillsButtonCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class PillsButtonPillsButtonEvent extends PillsButtonEvent {
    final String? value;

    const PillsButtonPillsButtonEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

