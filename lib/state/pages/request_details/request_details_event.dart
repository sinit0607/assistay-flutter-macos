part of 'request_details_bloc.dart';


abstract class RequestDetailsEvent extends Equatable {
const RequestDetailsEvent();

@override
List<Object?> get props => [];
  }


    class RequestDetailsCurrentSceneEvent extends RequestDetailsEvent {
    final Scene? value;

    const RequestDetailsCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class RequestDetailsMarkBtnEvent extends RequestDetailsEvent {
    final String? value;

    const RequestDetailsMarkBtnEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

