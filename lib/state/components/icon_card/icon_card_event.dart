part of 'icon_card_bloc.dart';


abstract class IconCardEvent extends Equatable {
const IconCardEvent();

@override
List<Object?> get props => [];
  }


    class IconCardCurrentSceneEvent extends IconCardEvent {
    final Scene? value;

    const IconCardCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

