part of 'all_request_page_bloc.dart';


abstract class AllRequestPageEvent extends Equatable {
const AllRequestPageEvent();

@override
List<Object?> get props => [];
  }


    class AllRequestPageCurrentSceneEvent extends AllRequestPageEvent {
    final Scene? value;

    const AllRequestPageCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AllRequestPageReqDataListEvent extends AllRequestPageEvent {
    final List<AllRequestPageReqDataList>? value;

    const AllRequestPageReqDataListEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AllRequestPagePendingReqListEvent extends AllRequestPageEvent {
    final List<AllRequestPagePendingReqList>? value;

    const AllRequestPagePendingReqListEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AllRequestPageCompletedReqListEvent extends AllRequestPageEvent {
    final List<AllRequestPageCompletedReqList>? value;

    const AllRequestPageCompletedReqListEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AllRequestPageCancelledReqListDataEvent extends AllRequestPageEvent {
    final List<AllRequestPageCancelledReqListData>? value;

    const AllRequestPageCancelledReqListDataEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AllRequestPageSelectedTabEvent extends AllRequestPageEvent {
    final String? value;

    const AllRequestPageSelectedTabEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AllRequestPageAllReqListLoadingEvent extends AllRequestPageEvent {
    final String? value;

    const AllRequestPageAllReqListLoadingEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class AllRequestPageTrigger01A19C755FD5747AB167377EE68B17C4OnLoadEvent extends AllRequestPageEvent {
  const AllRequestPageTrigger01A19C755FD5747AB167377EE68B17C4OnLoadEvent();
}
class AllRequestPageTrigger01A19C793515783C9BEB9DDCB32C8025OnLoadEvent extends AllRequestPageEvent {
  const AllRequestPageTrigger01A19C793515783C9BEB9DDCB32C8025OnLoadEvent();
}
class AllRequestPageTrigger01A19C81219A759980B39045C6705D5COnLoadEvent extends AllRequestPageEvent {
  const AllRequestPageTrigger01A19C81219A759980B39045C6705D5COnLoadEvent();
}
class AllRequestPageTrigger01A19C97F39B73919DE7C7205E0A88D7OnLoadEvent extends AllRequestPageEvent {
  const AllRequestPageTrigger01A19C97F39B73919DE7C7205E0A88D7OnLoadEvent();
}
class AllRequestPageTrigger01A19CA6050876D4876CEFCCFD2DD7E3OnLoadEvent extends AllRequestPageEvent {
  const AllRequestPageTrigger01A19CA6050876D4876CEFCCFD2DD7E3OnLoadEvent();
}
class AllRequestPageTrigger01A1CF3EF8587EA9969C7BF175FCDBBBOnLoadEvent extends AllRequestPageEvent {
  const AllRequestPageTrigger01A1CF3EF8587EA9969C7BF175FCDBBBOnLoadEvent();
}
class AllRequestPageTrigger01A1CFB48FEF787AA9F5A1BFA8746BF8OnClickEvent extends AllRequestPageEvent {
  const AllRequestPageTrigger01A1CFB48FEF787AA9F5A1BFA8746BF8OnClickEvent();
}
class AllRequestPageTrigger01A1E40D602D7D36AEF6AA8CD36DB6B2OnPullToRefreshEvent extends AllRequestPageEvent {
  const AllRequestPageTrigger01A1E40D602D7D36AEF6AA8CD36DB6B2OnPullToRefreshEvent();
}
class AllRequestPageTrigger01A1E85A417E750F9FFB7F5B2B3E2B54OnLoadEvent extends AllRequestPageEvent {
  const AllRequestPageTrigger01A1E85A417E750F9FFB7F5B2B3E2B54OnLoadEvent();
}
