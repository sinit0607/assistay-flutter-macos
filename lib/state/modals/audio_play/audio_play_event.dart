part of 'audio_play_bloc.dart';


abstract class AudioPlayEvent extends Equatable {
const AudioPlayEvent();

@override
List<Object?> get props => [];
  }


    class AudioPlayCurrentSceneEvent extends AudioPlayEvent {
    final Scene? value;

    const AudioPlayCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AudioPlayUrlEvent extends AudioPlayEvent {
    final String? value;

    const AudioPlayUrlEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class AudioPlayAudioFileNameEvent extends AudioPlayEvent {
    final String? value;

    const AudioPlayAudioFileNameEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class AudioPlayTrigger01A1E34EA629752298FE6C8E592A60AEOnClickEvent extends AudioPlayEvent {
  const AudioPlayTrigger01A1E34EA629752298FE6C8E592A60AEOnClickEvent();
}
class AudioPlayTrigger01A1E4DE06BE73FFA0CB06E9A4BAB0C4OnClickEvent extends AudioPlayEvent {
  const AudioPlayTrigger01A1E4DE06BE73FFA0CB06E9A4BAB0C4OnClickEvent();
}
class AudioPlayTrigger01A20D6FA52670498C352A7828617731OnClickEvent extends AudioPlayEvent {
  const AudioPlayTrigger01A20D6FA52670498C352A7828617731OnClickEvent();
}
