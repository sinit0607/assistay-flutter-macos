part of 'shimmer_test_bloc.dart';


abstract class ShimmerTestEvent extends Equatable {
const ShimmerTestEvent();

@override
List<Object?> get props => [];
  }


    class ShimmerTestCurrentSceneEvent extends ShimmerTestEvent {
    final Scene? value;

    const ShimmerTestCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

