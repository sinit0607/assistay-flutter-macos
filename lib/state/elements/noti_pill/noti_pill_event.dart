part of 'noti_pill_bloc.dart';


abstract class NotiPillEvent extends Equatable {
const NotiPillEvent();

@override
List<Object?> get props => [];
  }


    class NotiPillCurrentSceneEvent extends NotiPillEvent {
    final Scene? value;

    const NotiPillCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

