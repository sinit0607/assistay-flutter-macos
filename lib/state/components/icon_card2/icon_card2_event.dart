part of 'icon_card2_bloc.dart';


abstract class IconCard2Event extends Equatable {
const IconCard2Event();

@override
List<Object?> get props => [];
  }


    class IconCard2CurrentSceneEvent extends IconCard2Event {
    final Scene? value;

    const IconCard2CurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

