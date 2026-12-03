part of 'secondary_button_bloc.dart';


abstract class SecondaryButtonEvent extends Equatable {
const SecondaryButtonEvent();

@override
List<Object?> get props => [];
  }


    class SecondaryButtonCurrentSceneEvent extends SecondaryButtonEvent {
    final Scene? value;

    const SecondaryButtonCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

