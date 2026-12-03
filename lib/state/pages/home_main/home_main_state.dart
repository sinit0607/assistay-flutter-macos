part of 'home_main_bloc.dart';

    enum Scene {
        homeMainScene,
    }


class HomeMainState extends Equatable {
        final Scene currentScene;
        final int unreadNoti;
        final bool homeReqLoading;

    const HomeMainState({
        required this.currentScene,
        required this.unreadNoti,
        required this.homeReqLoading,
    });

    factory HomeMainState.initial() => HomeMainState(
        currentScene: Scene.homeMainScene,
        unreadNoti: 0,
        homeReqLoading: false,
    );

    HomeMainState copyWith({
        Scene? currentScene,
        int? unreadNoti,
        bool? homeReqLoading,
    }) {
    return HomeMainState(
        currentScene: currentScene ?? this.currentScene,
        unreadNoti: unreadNoti ?? this.unreadNoti,
        homeReqLoading: homeReqLoading ?? this.homeReqLoading,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    unreadNoti,
    homeReqLoading,
];
}
