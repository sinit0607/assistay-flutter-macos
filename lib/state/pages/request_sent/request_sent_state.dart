part of 'request_sent_bloc.dart';

    enum Scene {
        requestSentScene,
    }


class RequestSentState extends Equatable {
        final Scene currentScene;
        final String homeButtonText;
        final String pendingButton;
        final String backToHomeButton;
        final String viewReq;

    const RequestSentState({
        required this.currentScene,
        required this.homeButtonText,
        required this.pendingButton,
        required this.backToHomeButton,
        required this.viewReq,
    });

    factory RequestSentState.initial() => RequestSentState(
        currentScene: Scene.requestSentScene,
        homeButtonText: 'Home',
        pendingButton: 'pending',
        backToHomeButton: 'Back to Home',
        viewReq: 'View Request',
    );

    RequestSentState copyWith({
        Scene? currentScene,
        String? homeButtonText,
        String? pendingButton,
        String? backToHomeButton,
        String? viewReq,
    }) {
    return RequestSentState(
        currentScene: currentScene ?? this.currentScene,
        homeButtonText: homeButtonText ?? this.homeButtonText,
        pendingButton: pendingButton ?? this.pendingButton,
        backToHomeButton: backToHomeButton ?? this.backToHomeButton,
        viewReq: viewReq ?? this.viewReq,
    );
    }

@override
List<Object?> get props => [
    currentScene,
    homeButtonText,
    pendingButton,
    backToHomeButton,
    viewReq,
];
}
