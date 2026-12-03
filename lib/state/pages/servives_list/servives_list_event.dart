part of 'servives_list_bloc.dart';


abstract class ServivesListEvent extends Equatable {
const ServivesListEvent();

@override
List<Object?> get props => [];
  }


    class ServivesListCurrentSceneEvent extends ServivesListEvent {
    final Scene? value;

    const ServivesListCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class ServivesListTrigger01A18C6E27F775769957C59E2F1C2CC5OnChangeEvent extends ServivesListEvent {
  const ServivesListTrigger01A18C6E27F775769957C59E2F1C2CC5OnChangeEvent();
}
