part of 'admin_settings_bloc.dart';


abstract class AdminSettingsEvent extends Equatable {
const AdminSettingsEvent();

@override
List<Object?> get props => [];
  }


    class AdminSettingsCurrentSceneEvent extends AdminSettingsEvent {
    final Scene? value;

    const AdminSettingsCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class AdminSettingsTrigger01A18BD643B1762084535AD94781A173OnClickEvent extends AdminSettingsEvent {
  const AdminSettingsTrigger01A18BD643B1762084535AD94781A173OnClickEvent();
}
