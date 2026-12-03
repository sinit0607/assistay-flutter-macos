part of 'primary_button_bloc.dart';


abstract class PrimaryButtonEvent extends Equatable {
const PrimaryButtonEvent();

@override
List<Object?> get props => [];
  }


    class PrimaryButtonCurrentSceneEvent extends PrimaryButtonEvent {
    final Scene? value;

    const PrimaryButtonCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class PrimaryButtonPrimaryButtonNameEvent extends PrimaryButtonEvent {
    final String? value;

    const PrimaryButtonPrimaryButtonNameEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

