part of 'all_request_new_bloc.dart';


abstract class AllRequestNewEvent extends Equatable {
const AllRequestNewEvent();

@override
List<Object?> get props => [];
  }


    class AllRequestNewCurrentSceneEvent extends AllRequestNewEvent {
    final Scene? value;

    const AllRequestNewCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class AllRequestNewTrigger01A1E901456577C7AD689E5D9AA86C14FormSubmitEvent extends AllRequestNewEvent {
  const AllRequestNewTrigger01A1E901456577C7AD689E5D9AA86C14FormSubmitEvent();
}
