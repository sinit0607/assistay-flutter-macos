part of 'condition_builder_bloc.dart';


abstract class ConditionBuilderEvent extends Equatable {
const ConditionBuilderEvent();

@override
List<Object?> get props => [];
  }


    class ConditionBuilderCurrentSceneEvent extends ConditionBuilderEvent {
    final Scene? value;

    const ConditionBuilderCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

