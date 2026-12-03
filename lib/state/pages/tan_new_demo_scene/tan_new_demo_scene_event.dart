part of 'tan_new_demo_scene_bloc.dart';


abstract class TanNewDemoSceneEvent extends Equatable {
const TanNewDemoSceneEvent();

@override
List<Object?> get props => [];
  }


    class TanNewDemoSceneList1Event extends TanNewDemoSceneEvent {
    final List<String>? value;

    const TanNewDemoSceneList1Event(this.value);

    @override
    List<Object?> get props => [value];
      }

