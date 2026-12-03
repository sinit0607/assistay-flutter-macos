part of 'video_show_bloc.dart';


abstract class VideoShowEvent extends Equatable {
const VideoShowEvent();

@override
List<Object?> get props => [];
  }


    class VideoShowCurrentSceneEvent extends VideoShowEvent {
    final Scene? value;

    const VideoShowCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class VideoShowUrlEvent extends VideoShowEvent {
    final String? value;

    const VideoShowUrlEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class VideoShowVideoFileNameEvent extends VideoShowEvent {
    final String? value;

    const VideoShowVideoFileNameEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

