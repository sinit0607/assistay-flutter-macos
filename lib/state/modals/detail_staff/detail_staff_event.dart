part of 'detail_staff_bloc.dart';


abstract class DetailStaffEvent extends Equatable {
const DetailStaffEvent();

@override
List<Object?> get props => [];
  }


    class DetailStaffCurrentSceneEvent extends DetailStaffEvent {
    final Scene? value;

    const DetailStaffCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

