part of 'all_requests_bloc.dart';


abstract class AllRequestsEvent extends Equatable {
const AllRequestsEvent();

@override
List<Object?> get props => [];
  }


    class AllRequestsCurrentSceneEvent extends AllRequestsEvent {
    final Scene? value;

    const AllRequestsCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class AllRequestsTrigger01A187FBC06F7E8AAE8C2F30EF1322B3OnClickEvent extends AllRequestsEvent {
  const AllRequestsTrigger01A187FBC06F7E8AAE8C2F30EF1322B3OnClickEvent();
}
