enum UiEffectKind {
  toast,
  dialog,
  bottomSheet,
  dismissModal,
  dismissBottomSheet,
  dismissDrawer,
  formSubmit,
}

class UiEffect {
  final UiEffectKind kind;

  final String? componentId;

  final Map<String, Object?> payload;

  const UiEffect({
    required this.kind,
    this.componentId,
    this.payload = const {},
  });

  const UiEffect.toast({
    String? componentId,
    Map<String, Object?> payload = const {},
  }) : this(kind: UiEffectKind.toast, componentId: componentId, payload: payload);

  const UiEffect.dialog({
    String? componentId,
    Map<String, Object?> payload = const {},
  }) : this(kind: UiEffectKind.dialog, componentId: componentId, payload: payload);

  const UiEffect.bottomSheet({
    String? componentId,
    Map<String, Object?> payload = const {},
  }) : this(
          kind: UiEffectKind.bottomSheet,
          componentId: componentId,
          payload: payload,
        );

  UiEffect.formSubmit({required String formId})
      : this(kind: UiEffectKind.formSubmit, payload: {'formId': formId});

  const UiEffect.dismissModal() : this(kind: UiEffectKind.dismissModal);

  const UiEffect.dismissBottomSheet()
      : this(kind: UiEffectKind.dismissBottomSheet);

  const UiEffect.dismissDrawer() : this(kind: UiEffectKind.dismissDrawer);

  @override
  String toString() =>
      'UiEffect(${kind.name}, componentId: $componentId, payload: $payload)';
}
