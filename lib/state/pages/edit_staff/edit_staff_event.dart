part of 'edit_staff_bloc.dart';


abstract class EditStaffEvent extends Equatable {
const EditStaffEvent();

@override
List<Object?> get props => [];
  }


    class EditStaffCurrentSceneEvent extends EditStaffEvent {
    final Scene? value;

    const EditStaffCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class EditStaffSelectedCategoryIdsEvent extends EditStaffEvent {
    final List<EditStaffSelectedCategoryIds>? value;

    const EditStaffSelectedCategoryIdsEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class EditStaffCategoryObjEvent extends EditStaffEvent {
    final EditStaffCategoryObj? value;

    const EditStaffCategoryObjEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class EditStaffTmpCatObjEvent extends EditStaffEvent {
    final EditStaffTmpCatObj? value;

    const EditStaffTmpCatObjEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class EditStaffTrigger01A188557797764DAA53C783FC6BB5CAFormSubmitEvent extends EditStaffEvent {
  const EditStaffTrigger01A188557797764DAA53C783FC6BB5CAFormSubmitEvent();
}
class EditStaffTrigger01A1D01D0AA07D26AACB7D4E4D8AFE11OnLoadEvent extends EditStaffEvent {
  const EditStaffTrigger01A1D01D0AA07D26AACB7D4E4D8AFE11OnLoadEvent();
}
class EditStaffTrigger01A1D02B5CBA77DAAE5260222950C1B5OnLoadEvent extends EditStaffEvent {
  const EditStaffTrigger01A1D02B5CBA77DAAE5260222950C1B5OnLoadEvent();
}
class EditStaffTrigger01A18852FC5F7C6682EC2E27E1AF411CFormSubmitEvent extends EditStaffEvent {
  const EditStaffTrigger01A18852FC5F7C6682EC2E27E1AF411CFormSubmitEvent();
}
