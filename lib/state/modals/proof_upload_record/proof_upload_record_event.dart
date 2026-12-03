part of 'proof_upload_record_bloc.dart';


abstract class ProofUploadRecordEvent extends Equatable {
const ProofUploadRecordEvent();

@override
List<Object?> get props => [];
  }


    class ProofUploadRecordCurrentSceneEvent extends ProofUploadRecordEvent {
    final Scene? value;

    const ProofUploadRecordCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

