import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';

import 'constants_manager.dart';

enum Toast {
  error,
  success,
  info,
  warning,
}

extension ToastExtenstion on Toast {
  void show(BuildContext context, {required String title, Duration? duration}) {
    final style = Theme.of(context).textTheme.bodyMedium;
    const toastDuration = Duration(seconds: ConstantsManager.toastTimer);
    switch (this) {
      case Toast.error:
        return CherryToast.error(
          title: Text(title, style: style), toastDuration: duration ?? toastDuration,).show(context);
      case Toast.success:
        return CherryToast.success(
                title: Text(title, style: style), toastDuration: duration ?? toastDuration)
            .show(context);
      case Toast.info:
        return CherryToast.info(
                title: Text(title, style: style), toastDuration:  duration ?? toastDuration)
            .show(context);
      case Toast.warning:
        return CherryToast.warning(
                title: Text(title, style: style), toastDuration: duration ??  toastDuration)
            .show(context);
    }
  }
}

extension ConvertFlag on String {
  String get toFlag {
    return (this).toUpperCase().replaceAllMapped(RegExp(r'[A-Z]'),
        (match) => String.fromCharCode(match.group(0)!.codeUnitAt(0) + 127397));
  }
}

// extension  ConvertPrice on double {
//   String get toPrice {
//     return '${getIt<AppPrefs>().convertPrice(this).toStringAsFixed(2)} ${getIt<AppPrefs>().getCurrencyCode()}';
//   }
// }
