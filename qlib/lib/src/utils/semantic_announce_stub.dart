/// Native side of the Semantic Announce conditional-import pair. Mobile and
/// desktop announce through SemanticsService, so there is no live region to
/// maintain here (see q_semantic_announce.dart).
void announceOnWeb(String message, {required bool assertive}) {}

void clearWebAnnouncements() {}
