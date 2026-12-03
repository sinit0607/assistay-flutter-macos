part of 'image_display_bloc.dart';


abstract class ImageDisplayEvent extends Equatable {
const ImageDisplayEvent();

@override
List<Object?> get props => [];
  }


    class ImageDisplayCurrentSceneEvent extends ImageDisplayEvent {
    final Scene? value;

    const ImageDisplayCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class ImageDisplayLinkEvent extends ImageDisplayEvent {
    final String? value;

    const ImageDisplayLinkEvent(this.value);

    @override
    List<Object?> get props => [value];
      }
    class ImageDisplayImageFileNameEvent extends ImageDisplayEvent {
    final String? value;

    const ImageDisplayImageFileNameEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

