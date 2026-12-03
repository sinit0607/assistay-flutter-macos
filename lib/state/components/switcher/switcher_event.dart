part of 'switcher_bloc.dart';


abstract class SwitcherEvent extends Equatable {
const SwitcherEvent();

@override
List<Object?> get props => [];
  }


    class SwitcherCurrentSceneEvent extends SwitcherEvent {
    final Scene? value;

    const SwitcherCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

