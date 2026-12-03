part of 'proof_upload_photo_bloc.dart';


abstract class ProofUploadPhotoEvent extends Equatable {
const ProofUploadPhotoEvent();

@override
List<Object?> get props => [];
  }


    class ProofUploadPhotoCurrentSceneEvent extends ProofUploadPhotoEvent {
    final Scene? value;

    const ProofUploadPhotoCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

