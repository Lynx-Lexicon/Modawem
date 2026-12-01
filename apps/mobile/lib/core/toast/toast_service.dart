import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

abstract final class ToastService {
  static void _show({
    Widget? title,
    Widget? description,
    required ToastificationType type,
  }) {
    toastification.show(
      title: title,
      description: description,

      type: type,
      style: ToastificationStyle.flatColored,
      autoCloseDuration: const Duration(seconds: 3),
    );
  }

  static void success({Widget? title, Widget? description}) {
    _show(
      title: title,
      description: description,
      type: ToastificationType.success,
    );
  }

  static void error({Widget? title, Widget? description}) {
    _show(
      title: title,
      description: description,
      type: ToastificationType.error,
    );
  }
}
