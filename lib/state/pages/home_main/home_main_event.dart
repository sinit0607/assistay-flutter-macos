part of 'home_main_bloc.dart';


abstract class HomeMainEvent extends Equatable {
const HomeMainEvent();

@override
List<Object?> get props => [];
  }


    class HomeMainCurrentSceneEvent extends HomeMainEvent {
    final Scene? value;

    const HomeMainCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class HomeMainUnreadNotiEvent extends HomeMainEvent {
    final int? value;

    const HomeMainUnreadNotiEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class HomeMainHomeReqLoadingEvent extends HomeMainEvent {
    final bool? value;

    const HomeMainHomeReqLoadingEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class HomeMainTrigger01A182D69F5D7BA9BFF16C373AC8A3EBOnClickEvent extends HomeMainEvent {
  const HomeMainTrigger01A182D69F5D7BA9BFF16C373AC8A3EBOnClickEvent();
}
class HomeMainTrigger01A182D7335C7810B0174DAF2E043BF6OnClickEvent extends HomeMainEvent {
  const HomeMainTrigger01A182D7335C7810B0174DAF2E043BF6OnClickEvent();
}
class HomeMainTrigger01A182D7F2277FF38DFB094BFF730FCEOnClickEvent extends HomeMainEvent {
  const HomeMainTrigger01A182D7F2277FF38DFB094BFF730FCEOnClickEvent();
}
class HomeMainTrigger01A182D8909D73B2A33B9A23B4F139ACOnClickEvent extends HomeMainEvent {
  const HomeMainTrigger01A182D8909D73B2A33B9A23B4F139ACOnClickEvent();
}
class HomeMainTrigger01A182D978D576939ACD90FE33CE790AOnClickEvent extends HomeMainEvent {
  const HomeMainTrigger01A182D978D576939ACD90FE33CE790AOnClickEvent();
}
class HomeMainTrigger01A186A2313172B5A509A8A99CBEAB38OnLoadEvent extends HomeMainEvent {
  const HomeMainTrigger01A186A2313172B5A509A8A99CBEAB38OnLoadEvent();
}
class HomeMainTrigger01A18728762275DD8E7EF11C8BF303FFOnLoadEvent extends HomeMainEvent {
  const HomeMainTrigger01A18728762275DD8E7EF11C8BF303FFOnLoadEvent();
}
