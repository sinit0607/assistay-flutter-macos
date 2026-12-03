part of 'tertiary_button_bloc.dart';


abstract class TertiaryButtonEvent extends Equatable {
const TertiaryButtonEvent();

@override
List<Object?> get props => [];
  }


    class TertiaryButtonCurrentSceneEvent extends TertiaryButtonEvent {
    final Scene? value;

    const TertiaryButtonCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class TertiaryButtonViewReqButtonEvent extends TertiaryButtonEvent {
    final String? value;

    const TertiaryButtonViewReqButtonEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

