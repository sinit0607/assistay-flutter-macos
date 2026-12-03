part of 'accepted_bloc.dart';


abstract class AcceptedEvent extends Equatable {
const AcceptedEvent();

@override
List<Object?> get props => [];
  }


    class AcceptedCurrentSceneEvent extends AcceptedEvent {
    final Scene? value;

    const AcceptedCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

