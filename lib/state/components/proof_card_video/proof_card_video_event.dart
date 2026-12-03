part of 'proof_card_video_bloc.dart';


abstract class ProofCardVideoEvent extends Equatable {
const ProofCardVideoEvent();

@override
List<Object?> get props => [];
  }


    class ProofCardVideoCurrentSceneEvent extends ProofCardVideoEvent {
    final Scene? value;

    const ProofCardVideoCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

