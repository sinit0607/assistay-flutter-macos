part of 'tan_new_demo_bloc.dart';


abstract class TanNewDemoEvent extends Equatable {
const TanNewDemoEvent();

@override
List<Object?> get props => [];
  }


    class TanNewDemoCurrentSceneEvent extends TanNewDemoEvent {
    final Scene? value;

    const TanNewDemoCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

