part of 'request_page_new_bloc.dart';


abstract class RequestPageNewEvent extends Equatable {
const RequestPageNewEvent();

@override
List<Object?> get props => [];
  }


    class RequestPageNewCurrentSceneEvent extends RequestPageNewEvent {
    final Scene? value;

    const RequestPageNewCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

