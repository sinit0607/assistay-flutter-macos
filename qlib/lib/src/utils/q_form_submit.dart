import 'package:flutter/material.dart';
import '../q_form_manager.dart';

/// Utility to handle form submission with validation and data collection.
class QFormSubmit {
  /// Validates the form and returns the collected data.
  /// If [formId] is null, it cannot perform validation.
  static Future<QFormSubmitResult> validateAndSubmit({
    required String? formId,
  }) async {
    if (formId == null || formId.isEmpty) {
      return QFormSubmitResult(isValid: false, data: {});
    }

    final formKey = QFormManager().getFormKey(formId);
    if (formKey == null) {
      debugPrint('QFormSubmit: No FormState found for formId: $formId');
      return QFormSubmitResult(isValid: false, data: {});
    }

    var isValid = QFormManager().validate(formId);
    await Future.delayed(Duration(milliseconds: 0));
    isValid = QFormManager().validate(formId);
    final formData = QFormManager().getFormData(formId);

    return QFormSubmitResult(
      isValid: isValid,
      data: formData,
    );
  }

  /// Recursively resolves form field references in the API payload.
  /// If an array contains a single Map item whose resolved properties are lists of values,
  /// it will automatically explode/zip them into a list of multiple individual Map objects.
  static dynamic resolveUpdatedFormValues(dynamic obj, Map<String, dynamic>? updatedFormInputData) {
    if (obj is List) {
      if (obj.length == 1 && obj.first is Map) {
        final templateMap = obj.first as Map;
        final Map<dynamic, dynamic> resolvedMap = {};
        int maxListLength = -1;

        for (final key in templateMap.keys) {
          final val = resolveUpdatedFormValues(templateMap[key], updatedFormInputData);
          resolvedMap[key] = val;
          if (val is List) {
            if (val.length > maxListLength) {
              maxListLength = val.length;
            }
          }
        }

        if (maxListLength > 0) {
          final List<Map<String, dynamic>> exploded = [];
          for (int i = 0; i < maxListLength; i++) {
            final Map<String, dynamic> row = {};
            for (final key in resolvedMap.keys) {
              final val = resolvedMap[key];
              if (val is List) {
                row[key.toString()] = i < val.length ? val[i] : null;
              } else {
                row[key.toString()] = val;
              }
            }
            exploded.add(row);
          }
          return exploded;
        } else {
          return [resolvedMap];
        }
      }

      return obj.map((v) => resolveUpdatedFormValues(v, updatedFormInputData)).toList();
    }

    if (obj is Map) {
      final Map<String, dynamic> res = {};
      for (final key in obj.keys) {
        res[key.toString()] = resolveUpdatedFormValues(obj[key], updatedFormInputData);
      }
      return res;
    }

    if (obj is String && obj.startsWith('updatedFormInputData?.')) {
      final key = obj.split('?.')[1];
      return updatedFormInputData?[key];
    }

    return obj;
  }
}

class QFormSubmitResult {
  final bool isValid;
  final Map<String, dynamic> data;

  QFormSubmitResult({
    required this.isValid,
    required this.data,
  });
}

