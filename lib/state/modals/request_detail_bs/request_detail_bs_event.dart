part of 'request_detail_bs_bloc.dart';


abstract class RequestDetailBSEvent extends Equatable {
const RequestDetailBSEvent();

@override
List<Object?> get props => [];
  }


    class RequestDetailBSCurrentSceneEvent extends RequestDetailBSEvent {
    final Scene? value;

    const RequestDetailBSCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class RequestDetailBSTrigger01A196A481E57D768EBBC9278A84E5FFOnLoadEvent extends RequestDetailBSEvent {
  const RequestDetailBSTrigger01A196A481E57D768EBBC9278A84E5FFOnLoadEvent();
}
class RequestDetailBSTrigger01A1DE037B2D706C83F946C4EC970C83OnClickEvent extends RequestDetailBSEvent {
  final dynamic item;
  const RequestDetailBSTrigger01A1DE037B2D706C83F946C4EC970C83OnClickEvent({this.item});
  @override
  List<Object?> get props => [item];
}
