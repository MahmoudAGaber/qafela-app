import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'app_const.dart';




extension NonNullString on String? {
  String orEmpty() {
    if (this == null) {
      return '';
    } else {
      return this!;
    }
  }

  Color toHexa() {
    return Color(int.parse('0xff$this'));
  }
}

extension NonNullint on int? {
  int orZero() {
    if (this == null) {
      return 0;
    } else {
      return this!;
    }
  }

  int orOne() {
    if (this == null) {
      return 1;
    } else {
      return this!;
    }
  }
}

extension NonNulldouble on double? {
  double orDZero() {
    if (this == null) {
      return 0.0;
    } else {
      return this!;
    }
  }
}

extension NonNullbool on bool? {
  bool orFalse() {
    if (this == null) {
      return false;
    } else {
      return this!;
    }
  }
}

extension ColorExtention on Color {
  String toHexa() {
    return value.toRadixString(16).substring(2);
  }
}

extension NonNullList on List? {
  List orEmpty() {
    if (this == null) {
      return [];
    } else {
      return this!;
    }
  }
}

extension DateTimeExtention on DateTime? {
  String toStringWithoutTime() {
    final date = toString();
    return date.split(' ')[0];
  }

  DateTime orNow() {
    if (this == null) {
      return DateTime.now();
    } else {
      return this!;
    }
  }
}

// extension TimeFormat on String {
//   String toAuctionTime() {
//     try {
//       final targetDateTime = DateTime.parse(this);
//       final now = DateTime.now();
//       final remainingTime = targetDateTime.difference(now).inSeconds;
//
//       if (remainingTime <= 0) return LocaleKeys.ended.tr();
//
//       final days = remainingTime ~/ 86400;
//       final hours = (remainingTime % 86400) ~/ 3600;
//       final minutes = (remainingTime % 3600) ~/ 60;
//       final seconds = remainingTime % 60;
//
//       String result = '';
//       if (days > 0) result += '$days ${LocaleKeys.days.tr()} ';
//       if (hours > 0) result += '$hours ${LocaleKeys.hours.tr()} ';
//       if (minutes > 0) result += '$minutes ${LocaleKeys.minutes.tr()} ';
//       if (days == 0 && hours == 0 && minutes == 0) result += '$seconds ${LocaleKeys.seconds.tr()}';
//
//       return result.trim();
//     } catch (e) {
//       return "invalid date";
//     }
//   }
// }

extension AgoTime on String {
  String toAgoTime() {
    try {
      final dateTime = DateTime.parse(this);
      final now = DateTime.now();
      final difference = now.difference(dateTime);

      if (difference.inDays > 7) {
        return "${difference.inDays ~/ 7} ${difference.inDays ~/ 7 > 1 ? 'weeks' : 'week'} ago";
      } else if (difference.inDays >= 1) {
        return "${difference.inDays} ${difference.inDays > 1 ? 'days' : 'day'} ago";
      } else if (difference.inHours >= 1) {
        return "${difference.inHours} ${difference.inHours > 1 ? 'hours' : 'hour'} ago";
      } else if (difference.inMinutes >= 1) {
        return "${difference.inMinutes} ${difference.inMinutes > 1 ? 'minutes' : 'minute'} ago";
      } else {
        return "just now";
      }
    } catch (e) {
      return "invalid date";
    }
  }
}

extension FormattedDate on String {
  String toFormattedDate() {
    try {
      final dateTime = DateTime.parse(this);
      return DateFormat('MMM d, yyyy').format(dateTime);
    } catch (e) {
      return "";
    }
  }
}

extension PriceFormatter on String {
  String formatPrice() {
    if (isEmpty) return this;

    final num? value = num.tryParse(this);
    if (value == null) return this;

    if (value >= 1000000000) {
      return '${(value / 1000000000).toStringAsFixed(3)}B';
    } else if (value >= 1000000) {
      return '${(value / 1000000).toStringAsFixed(3)}M';
    } else if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(2)}K';
    } else {
      return value.toStringAsFixed(0);
    }
  }
}

/// Extension to convert relative image paths to network URLs
extension ImageUrlExtension on String? {
  /// Converts relative image paths (e.g., "/assets/barter/basmati_rice.png")
  /// to full network URLs (e.g., "http://localhost:4000/assets/barter/basmati_rice.png")
  String? toNetworkImageUrl() {
    if (this == null || this!.isEmpty) {
      return null;
    }

    final path = this!;

    // If already a full URL (http/https), return as is
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return path;
    }

    // If it's an asset path (starts with /assets/), convert to network URL
    if (path.startsWith('/')) {
      return '${AppConst.baseServerUrl}$path';
    }

    // If it starts with assets/ (without leading slash), add it
    if (path.startsWith('assets/')) {
      return '${AppConst.baseServerUrl}/$path';
    }

    // Default: prepend base server URL
    return '${AppConst.baseServerUrl}/$path';
  }
}

/// Extension to convert relative image paths to network URLs (non-nullable String)
extension ImageUrlExtensionNonNull on String {
  /// Converts relative image paths (e.g., "/assets/barter/basmati_rice.png")
  /// to full network URLs (e.g., "http://localhost:4000/assets/barter/basmati_rice.png")
  String toNetworkImageUrl() {
    // If already a full URL (http/https), return as is
    if (startsWith('http://') || startsWith('https://')) {
      return this;
    }

    // If it's an asset path (starts with /assets/), convert to network URL
    if (startsWith('/')) {
      return '${AppConst.baseServerUrl}$this';
    }

    // If it starts with assets/ (without leading slash), add it
    if (startsWith('assets/')) {
      return '${AppConst.baseServerUrl}/$this';
    }

    // Default: prepend base server URL
    return '${AppConst.baseServerUrl}/$this';
  }
}
