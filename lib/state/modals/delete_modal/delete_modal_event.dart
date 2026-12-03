part of 'delete_modal_bloc.dart';


abstract class DeleteModalEvent extends Equatable {
const DeleteModalEvent();

@override
List<Object?> get props => [];
  }


    class DeleteModalCurrentSceneEvent extends DeleteModalEvent {
    final Scene? value;

    const DeleteModalCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class DeleteModalDeleteIdEvent extends DeleteModalEvent {
    final String? value;

    const DeleteModalDeleteIdEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class DeleteModalRouteNameWillBeDeleteEvent extends DeleteModalEvent {
    final String? value;

    const DeleteModalRouteNameWillBeDeleteEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

