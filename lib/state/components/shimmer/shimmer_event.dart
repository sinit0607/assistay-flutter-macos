part of 'shimmer_bloc.dart';


abstract class ShimmerEvent extends Equatable {
const ShimmerEvent();

@override
List<Object?> get props => [];
  }


    class ShimmerCurrentSceneEvent extends ShimmerEvent {
    final Scene? value;

    const ShimmerCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

