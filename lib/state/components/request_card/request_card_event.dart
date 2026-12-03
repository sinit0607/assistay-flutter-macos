part of 'request_card_bloc.dart';


abstract class RequestCardEvent extends Equatable {
const RequestCardEvent();

@override
List<Object?> get props => [];
  }


    class RequestCardCurrentSceneEvent extends RequestCardEvent {
    final Scene? value;

    const RequestCardCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

