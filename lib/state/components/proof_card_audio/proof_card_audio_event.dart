part of 'proof_card_audio_bloc.dart';


abstract class ProofCardAudioEvent extends Equatable {
const ProofCardAudioEvent();

@override
List<Object?> get props => [];
  }


    class ProofCardAudioCurrentSceneEvent extends ProofCardAudioEvent {
    final Scene? value;

    const ProofCardAudioCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

