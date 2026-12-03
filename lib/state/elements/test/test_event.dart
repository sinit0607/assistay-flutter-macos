part of 'test_bloc.dart';


abstract class TestEvent extends Equatable {
const TestEvent();

@override
List<Object?> get props => [];
  }


    class TestCurrentSceneEvent extends TestEvent {
    final Scene? value;

    const TestCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

