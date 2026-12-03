part of 'video_show_bloc.dart';

    enum Scene {
        videoShowScene,
    }


class VideoShowState extends Equatable {
        final Scene currentScene;
        final String url;
        final String videoFileName;

    const VideoShowState({
        required this.currentScene,
        required this.url,
        required this.videoFileName,
    });

    factory VideoShowState.initial() => VideoShowState(
        currentScene: Scene.videoShowScene,
        url: 'https://cdn.pixabay.com/video/2026/05/16/353078_tiny.mp4',
        videoFileName: 'video.mp4',
    );

    VideoShowState copyWith({
        Scene? currentScene,
        String? url,
        String? videoFileName,
    }) {
    return VideoShowState(
        currentScene: currentScene ?? this.currentScene,
        url: url ?? this.url,
        videoFileName: videoFileName ?? this.videoFileName,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    url,
    videoFileName,
];
}
