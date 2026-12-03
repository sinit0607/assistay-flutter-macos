part of 'add_user_bloc.dart';


abstract class AddUserEvent extends Equatable {
const AddUserEvent();

@override
List<Object?> get props => [];
  }


    class AddUserCurrentSceneEvent extends AddUserEvent {
    final Scene? value;

    const AddUserCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class AddUserTrigger01A19B5DB15C7B97A4A4E83878927FD3FormSubmitEvent extends AddUserEvent {
  const AddUserTrigger01A19B5DB15C7B97A4A4E83878927FD3FormSubmitEvent();
}
class AddUserTrigger01A19C6DE51E7FEDAB7C58B30CB956FFFormSubmitEvent extends AddUserEvent {
  const AddUserTrigger01A19C6DE51E7FEDAB7C58B30CB956FFFormSubmitEvent();
}
