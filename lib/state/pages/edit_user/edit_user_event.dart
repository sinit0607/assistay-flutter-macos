part of 'edit_user_bloc.dart';


abstract class EditUserEvent extends Equatable {
const EditUserEvent();

@override
List<Object?> get props => [];
  }


    class EditUserCurrentSceneEvent extends EditUserEvent {
    final Scene? value;

    const EditUserCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class EditUserTrigger01A1A04F07817DAF97F8FC09E2E79A6AOnClickEvent extends EditUserEvent {
  const EditUserTrigger01A1A04F07817DAF97F8FC09E2E79A6AOnClickEvent();
}
class EditUserTrigger01A1A050884A7664A711FE891B353279OnClickEvent extends EditUserEvent {
  const EditUserTrigger01A1A050884A7664A711FE891B353279OnClickEvent();
}
class EditUserTrigger01A19FEFEE3D71EB8C0BFB72E182F2DDFormSubmitEvent extends EditUserEvent {
  const EditUserTrigger01A19FEFEE3D71EB8C0BFB72E182F2DDFormSubmitEvent();
}
