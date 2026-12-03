part of 'add_staff_bloc.dart';


abstract class AddStaffEvent extends Equatable {
const AddStaffEvent();

@override
List<Object?> get props => [];
  }


    class AddStaffCurrentSceneEvent extends AddStaffEvent {
    final Scene? value;

    const AddStaffCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AddStaffSelectedCategoryCheckedEvent extends AddStaffEvent {
    final List<AddStaffSelectedCategoryChecked>? value;

    const AddStaffSelectedCategoryCheckedEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AddStaffSelectedCategoryArrayObjEvent extends AddStaffEvent {
    final List<AddStaffSelectedCategoryArrayObj>? value;

    const AddStaffSelectedCategoryArrayObjEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AddStaffNewCategoryListArrayObjectEvent extends AddStaffEvent {
    final List<AddStaffNewCategoryListArrayObject>? value;

    const AddStaffNewCategoryListArrayObjectEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AddStaffCategoryObjEvent extends AddStaffEvent {
    final AddStaffCategoryObj? value;

    const AddStaffCategoryObjEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class AddStaffTrigger01A1BF46C1B77E98BBD7B995F42C3548OnLoadEvent extends AddStaffEvent {
  const AddStaffTrigger01A1BF46C1B77E98BBD7B995F42C3548OnLoadEvent();
}
class AddStaffTrigger01A19BA67B85729A8C5C514CA91406E4FormSubmitEvent extends AddStaffEvent {
  const AddStaffTrigger01A19BA67B85729A8C5C514CA91406E4FormSubmitEvent();
}
class AddStaffTrigger01A19C6E0FAE735D8976074312BBC81CFormSubmitEvent extends AddStaffEvent {
  const AddStaffTrigger01A19C6E0FAE735D8976074312BBC81CFormSubmitEvent();
}
