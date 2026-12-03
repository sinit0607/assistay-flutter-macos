part of 'new_request_bloc.dart';


abstract class NewRequestEvent extends Equatable {
const NewRequestEvent();

@override
List<Object?> get props => [];
  }


    class NewRequestCurrentSceneEvent extends NewRequestEvent {
    final Scene? value;

    const NewRequestCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class NewRequestDetailsEvent extends NewRequestEvent {
    final String? value;

    const NewRequestDetailsEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class NewRequestSubmitReqBtnEvent extends NewRequestEvent {
    final String? value;

    const NewRequestSubmitReqBtnEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class NewRequestQuickOptionsEvent extends NewRequestEvent {
    final List<NewRequestQuickOptions>? value;

    const NewRequestQuickOptionsEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class NewRequestTrigger01A187034FFA73A48A6413AC0283EA57OnClickEvent extends NewRequestEvent {
  const NewRequestTrigger01A187034FFA73A48A6413AC0283EA57OnClickEvent();
}
