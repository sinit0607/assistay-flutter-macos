part of 'user_list_bloc.dart';


abstract class UserListEvent extends Equatable {
const UserListEvent();

@override
List<Object?> get props => [];
  }


    class UserListCurrentSceneEvent extends UserListEvent {
    final Scene? value;

    const UserListCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class UserListSelectedRoleActiveEvent extends UserListEvent {
    final String? value;

    const UserListSelectedRoleActiveEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class UserListUsersRoleTabEvent extends UserListEvent {
    final List<UserListUsersRoleTab>? value;

    const UserListUsersRoleTabEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class UserListSelectedTabRoleEvent extends UserListEvent {
    final String? value;

    const UserListSelectedTabRoleEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class UserListAllTabEvent extends UserListEvent {
    final int? value;

    const UserListAllTabEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class UserListAdminTabEvent extends UserListEvent {
    final int? value;

    const UserListAdminTabEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class UserListUserTabEvent extends UserListEvent {
    final int? value;

    const UserListUserTabEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class UserListTrigger01A1C5E873697D77A7C135E01BAB9AE5OnClickEvent extends UserListEvent {
  const UserListTrigger01A1C5E873697D77A7C135E01BAB9AE5OnClickEvent();
}
class UserListTrigger01A1C5EAA48A7939AB049A71AD0DCC74OnClickEvent extends UserListEvent {
  const UserListTrigger01A1C5EAA48A7939AB049A71AD0DCC74OnClickEvent();
}
class UserListTrigger01A1C5EB168C7F4B8F03918B233F2243OnClickEvent extends UserListEvent {
  const UserListTrigger01A1C5EB168C7F4B8F03918B233F2243OnClickEvent();
}
class UserListTrigger01A1C97825F478C999C27BEAA0A6DC0BOnClickEvent extends UserListEvent {
  final dynamic item;
  final int? itemIndex;
  const UserListTrigger01A1C97825F478C999C27BEAA0A6DC0BOnClickEvent({this.item, this.itemIndex});
  @override
  List<Object?> get props => [item, itemIndex];
}
class UserListTrigger01A19B73097470E4B9C7EFF2C405E1A4FormSubmitEvent extends UserListEvent {
  const UserListTrigger01A19B73097470E4B9C7EFF2C405E1A4FormSubmitEvent();
}
class UserListTrigger01A19B82A401710099CAFD2B44EF628AFormSubmitEvent extends UserListEvent {
  const UserListTrigger01A19B82A401710099CAFD2B44EF628AFormSubmitEvent();
}
