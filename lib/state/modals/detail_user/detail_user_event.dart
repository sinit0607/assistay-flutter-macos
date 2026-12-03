part of 'detail_user_bloc.dart';


abstract class DetailUserEvent extends Equatable {
const DetailUserEvent();

@override
List<Object?> get props => [];
  }


    class DetailUserCurrentSceneEvent extends DetailUserEvent {
    final Scene? value;

    const DetailUserCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

