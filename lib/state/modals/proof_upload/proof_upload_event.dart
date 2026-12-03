part of 'proof_upload_bloc.dart';


abstract class ProofUploadEvent extends Equatable {
const ProofUploadEvent();

@override
List<Object?> get props => [];
  }


    class ProofUploadCurrentSceneEvent extends ProofUploadEvent {
    final Scene? value;

    const ProofUploadCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

class ProofUploadTrigger01A1AFCF7590775EB1280BA6893062CEOnClickEvent extends ProofUploadEvent {
  const ProofUploadTrigger01A1AFCF7590775EB1280BA6893062CEOnClickEvent();
}
class ProofUploadTrigger01A1B034F6AA773599F393AD959313B4OnClickEvent extends ProofUploadEvent {
  const ProofUploadTrigger01A1B034F6AA773599F393AD959313B4OnClickEvent();
}
