part of 'delete_admin_settings_bloc.dart';


abstract class DeleteAdminSettingsEvent extends Equatable {
const DeleteAdminSettingsEvent();

@override
List<Object?> get props => [];
  }


    class DeleteAdminSettingsCurrentSceneEvent extends DeleteAdminSettingsEvent {
    final Scene? value;

    const DeleteAdminSettingsCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class DeleteAdminSettingsDeleteIdEvent extends DeleteAdminSettingsEvent {
    final String? value;

    const DeleteAdminSettingsDeleteIdEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class DeleteAdminSettingsActionNameEvent extends DeleteAdminSettingsEvent {
    final String? value;

    const DeleteAdminSettingsActionNameEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class DeleteAdminSettingsRouteNameEvent extends DeleteAdminSettingsEvent {
    final String? value;

    const DeleteAdminSettingsRouteNameEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class DeleteAdminSettingsTrigger01A1A1301DDB7179BD0345E115A06E38OnClickEvent extends DeleteAdminSettingsEvent {
  const DeleteAdminSettingsTrigger01A1A1301DDB7179BD0345E115A06E38OnClickEvent();
}
