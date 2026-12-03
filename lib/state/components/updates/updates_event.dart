part of 'updates_bloc.dart';


abstract class UpdatesEvent extends Equatable {
const UpdatesEvent();

@override
List<Object?> get props => [];
  }


    class UpdatesCurrentSceneEvent extends UpdatesEvent {
    final Scene? value;

    const UpdatesCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

