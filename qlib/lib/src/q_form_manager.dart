import 'package:flutter/material.dart';

class QFormManager {
  static final QFormManager _instance = QFormManager._internal();
  factory QFormManager() => _instance;
  QFormManager._internal();

  final Map<String, GlobalKey<FormState>> _formKeys = {};
  final Map<String, Map<String, dynamic>> _formData = {};
  final Map<String, Map<String, ValueNotifier<String?>>> _formErrors = {};
  // Synchronous mirror of the latest error per field. The notifier above drives
  // the UI and is updated post-frame (can't notify during build); validate()
  // must NOT read it because right after running the validators those updates
  // are still pending. This map is written synchronously so validate() sees the
  // current errors immediately.
  final Map<String, Map<String, String?>> _formErrorValues = {};
  final Map<String, Map<String, Object>> _fieldOwners = {};

  /// Registers a form key for a specific form ID
  void registerForm(String formId, GlobalKey<FormState> key) {
    final id = formId.trim();
    _formKeys[id] = key;
    _formData[id] ??= {};
    _formErrors[id] ??= {};
  }

  /// Unregisters a form.
  ///
  /// Pass the form's [key] so a disposing form only removes ITS OWN
  /// registration. During a responsive layout swap (e.g. desktop -> mobile) the
  /// replacement form mounts and registers the same formId with a new key
  /// BEFORE the old form disposes; without this guard the old form's dispose
  /// would clobber the new registration, leaving "No FormState found".
  void unregisterForm(String formId, [GlobalKey<FormState>? key]) {
    final id = formId.trim();
    if (key != null &&
        _formKeys[id] != null &&
        !identical(_formKeys[id], key)) {
      return;
    }
    _formKeys.remove(id);
    _formData.remove(id);
    _formErrors.remove(id);
    _formErrorValues.remove(id);
    _fieldOwners.remove(id);
  }

  /// Marks [owner] as the current holder of [fieldName] (a disposing repeater
  /// row only clears its own field; on a layout swap the replacement widget
  /// re-claims first, so the old dispose is a no-op — see [releaseField]).
  void claimField(String formId, String fieldName, Object owner) {
    final id = formId.trim();
    final name = fieldName.trim();
    (_fieldOwners[id] ??= {})[name] = owner;
  }

  /// Clears [fieldName]'s value + error when its owning row is disposed (e.g. a
  /// repeater row was deleted), so getFormData stops reporting the removed row.
  /// No-op if another widget already re-claimed the field (layout swap).
  void releaseField(String formId, String fieldName, Object owner) {
    final id = formId.trim();
    final name = fieldName.trim();
    if (identical(_fieldOwners[id]?[name], owner)) {
      _fieldOwners[id]!.remove(name);
      _formData[id]?.remove(name);
      _formErrors[id]?.remove(name);
      _formErrorValues[id]?.remove(name);
    }
  }

  /// Clears all collected values + errors for [formId] WITHOUT dropping the
  /// form's registration (its key stays valid for any still-mounted instance).
  ///
  /// Used when the user navigates AWAY from a form page without submitting.
  /// Navigation here is push-based, so the form page stays alive in the stack
  /// and its data would otherwise persist and reappear when the form is
  /// re-entered. See [QForm]'s RouteAware.didPushNext.
  void clearFormData(String? formId) {
    if (formId == null) return;
    final id = formId.trim();
    _formData[id]?.clear();
    _formErrorValues[id]?.clear();
    _fieldOwners[id]?.clear();
    final errs = _formErrors[id];
    if (errs != null) {
      for (final notifier in errs.values) {
        notifier.value = null;
      }
    }
  }

  /// Updates a field value in a specific form
  void updateField(String formId, String fieldName, dynamic value) {
    final id = formId.trim();
    final name = fieldName.trim();
    _formData[id] ??= {};
    _formData[id]![name] = value;
  }

  /// Gets a field value from a specific form
  dynamic getFieldValue(String formId, String fieldName) {
    final id = formId.trim();
    final name = fieldName.trim();
    return _formData[id]?[name];
  }

  /// Updates a field error in a specific form
  void updateError(String formId, String fieldName, String? error) {
    final id = formId.trim();
    final name = fieldName.trim();
    debugPrint(
      'QFormManager: updateError(id: $id, name: $name, error: $error)',
    );
    _formErrors[id] ??= {};
    _formErrors[id]![name] ??= ValueNotifier<String?>(null);
    // Synchronous source of truth for validate().
    (_formErrorValues[id] ??= {})[name] = error;

    // Ensure we don't update the notifier during a build phase
    if (_formErrors[id]![name]!.value != error) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _formErrors[id]![name]!.value = error;
      });
    }
  }

  /// Gets the error notifier for a field
  ValueNotifier<String?> getErrorNotifier(String formId, String fieldName) {
    final id = formId.trim();
    final name = fieldName.trim();
    _formErrors[id] ??= {};
    _formErrors[id]![name] ??= ValueNotifier<String?>(null);
    return _formErrors[id]![name]!;
  }

  /// Validates a form and returns the result
  bool validate(String formId) {
    var id = formId.trim();
    var key = _formKeys[id];
    if (key == null) {
      if (_formKeys.length == 1) {
        id = _formKeys.keys.first;
        key = _formKeys[id];
      } else {
        debugPrint('QFormManager: Form with ID $formId not found');
        return false;
      }
    }

    // Runs every field validator. The validators report errors via updateError
    // (which fills _formErrorValues synchronously) and return null themselves, so
    // isKeyValid alone never reflects them — read the synchronous error map.
    final isKeyValid = key?.currentState?.validate() ?? false;
    final hasExternalErrors = _formErrorValues[id]?.values.any((e) => e != null && e.isNotEmpty) ?? false;

    return isKeyValid && !hasExternalErrors;
  }

  Map<String, dynamic> getFormData(String formId) {
    var rawData = _formData[formId.trim()] ?? {};
    if (rawData.isEmpty && _formData.isNotEmpty) {
      if (_formData.length == 1) {
        rawData = _formData.values.first;
      } else {
        final found = _formData.values.firstWhere((m) => m.isNotEmpty, orElse: () => {});
        if (found.isNotEmpty) rawData = found;
      }
    }
    final Map<String, dynamic> processedData = {};

    final RegExp groupKeyRegExp = RegExp(r'^(.+)~~(.+)_(\d+)$');
    final RegExp indexedKeyRegExp = RegExp(r'^(.+)_(\d+)$');

    final Map<String, Map<int, Map<String, dynamic>>> objectGroups = {};
    final Map<String, Map<int, dynamic>> flatGroups = {};

    rawData.forEach((key, value) {
      final gm = groupKeyRegExp.firstMatch(key);
      if (gm != null) {
        final group = gm.group(1)!;
        final sub = gm.group(2)!;
        final index = int.parse(gm.group(3)!);
        objectGroups
            .putIfAbsent(group, () => {})
            .putIfAbsent(index, () => {})[sub] = value;
        return;
      }
      final im = indexedKeyRegExp.firstMatch(key);
      if (im != null) {
        final base = im.group(1)!;
        final index = int.parse(im.group(2)!);
        flatGroups.putIfAbsent(base, () => {})[index] = value;
        return;
      }
      processedData[key] = value;
    });

    objectGroups.forEach((group, rows) {
      if (rows.isEmpty) return;
      final maxIndex = rows.keys.reduce((a, b) => a > b ? a : b);
      final list = <Map<String, dynamic>>[];
      for (var i = 0; i <= maxIndex; i++) {
        list.add(rows[i] ?? <String, dynamic>{});
      }
      processedData[group] = list;
    });

    flatGroups.forEach((base, indexMap) {
      if (indexMap.isEmpty) return;
      final maxIndex = indexMap.keys.reduce((a, b) => a > b ? a : b);
      final list = List<dynamic>.filled(maxIndex + 1, null, growable: true);
      indexMap.forEach((i, v) => list[i] = v);
      processedData[base] = list;
    });

    return processedData;
  }


  /// Gets the form key
  GlobalKey<FormState>? getFormKey(String formId) {
    return _formKeys[formId];
  }

  /// Resets a form
  void reset(String formId) {
    final id = formId.trim();
    _formKeys[id]?.currentState?.reset();
    _formData[id]?.clear();
    _formErrorValues[id]?.clear();
  }
}
