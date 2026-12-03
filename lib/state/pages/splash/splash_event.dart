part of 'splash_bloc.dart';


abstract class SplashEvent extends Equatable {
const SplashEvent();

@override
List<Object?> get props => [];
  }


    class SplashCurrentSceneEvent extends SplashEvent {
    final Scene? value;

    const SplashCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class SplashTrigger01A1D50D723E74268CF597218806EE25OnLoadEvent extends SplashEvent {
  const SplashTrigger01A1D50D723E74268CF597218806EE25OnLoadEvent();
}
