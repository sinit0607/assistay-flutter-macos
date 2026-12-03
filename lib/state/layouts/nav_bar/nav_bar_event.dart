part of 'nav_bar_bloc.dart';


abstract class NavBarEvent extends Equatable {
const NavBarEvent();

@override
List<Object?> get props => [];
  }


    class NavBarCurrentSceneEvent extends NavBarEvent {
    final Scene? value;

    const NavBarCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

