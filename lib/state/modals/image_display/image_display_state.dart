part of 'image_display_bloc.dart';

    enum Scene {
        imageDisplayScene,
    }


class ImageDisplayState extends Equatable {
        final Scene currentScene;
        final String link;
        final String imageFileName;

    const ImageDisplayState({
        required this.currentScene,
        required this.link,
        required this.imageFileName,
    });

    factory ImageDisplayState.initial() => ImageDisplayState(
        currentScene: Scene.imageDisplayScene,
        link: 'https://images.unsplash.com/photo-1791228753696-4ed74d67fcb0?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
        imageFileName: 'example.jpg',
    );

    ImageDisplayState copyWith({
        Scene? currentScene,
        String? link,
        String? imageFileName,
    }) {
    return ImageDisplayState(
        currentScene: currentScene ?? this.currentScene,
        link: link ?? this.link,
        imageFileName: imageFileName ?? this.imageFileName,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    link,
    imageFileName,
];
}
