part of 'header_bloc.dart';


abstract class HeaderEvent extends Equatable {
const HeaderEvent();

@override
List<Object?> get props => [];
  }


    class HeaderCurrentSceneEvent extends HeaderEvent {
    final Scene? value;

    const HeaderCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

