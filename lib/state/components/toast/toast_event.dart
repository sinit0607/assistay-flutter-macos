part of 'toast_bloc.dart';


abstract class ToastEvent extends Equatable {
const ToastEvent();

@override
List<Object?> get props => [];
  }


    class ToastCurrentSceneEvent extends ToastEvent {
    final Scene? value;

    const ToastCurrentSceneEvent(this.value);

    @override
    List<Object?> get props => [value];
      }

