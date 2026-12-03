/// Native side of the Prevent Screenshot conditional-import pair. The web
/// deterrent is a no-op here — mobile blocks capture through the OS instead
/// (see q_prevent_screenshot.dart).
void setWebDeterrent({
  required bool enable,
  required bool disableRightClick,
  required bool disableTextSelection,
}) {}
