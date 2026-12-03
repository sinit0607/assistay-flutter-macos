part of 'inner_nav_bloc.dart';


abstract class InnerNavEvent extends Equatable {
const InnerNavEvent();

@override
List<Object?> get props => [];
  }


    class InnerNavCurrentSceneEvent extends InnerNavEvent {
    final Scene? value;

    const InnerNavCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

