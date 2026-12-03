part of 'request_sent_bloc.dart';


abstract class RequestSentEvent extends Equatable {
const RequestSentEvent();

@override
List<Object?> get props => [];
  }


    class RequestSentCurrentSceneEvent extends RequestSentEvent {
    final Scene? value;

    const RequestSentCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class RequestSentHomeButtonTextEvent extends RequestSentEvent {
    final String? value;

    const RequestSentHomeButtonTextEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class RequestSentPendingButtonEvent extends RequestSentEvent {
    final String? value;

    const RequestSentPendingButtonEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class RequestSentBackToHomeButtonEvent extends RequestSentEvent {
    final String? value;

    const RequestSentBackToHomeButtonEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class RequestSentViewReqEvent extends RequestSentEvent {
    final String? value;

    const RequestSentViewReqEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class RequestSentTrigger01A18D47BAC9726D9CB0EAF6B4E2B5D2OnClickEvent extends RequestSentEvent {
  const RequestSentTrigger01A18D47BAC9726D9CB0EAF6B4E2B5D2OnClickEvent();
}
