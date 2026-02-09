import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:adiyogi/common/types/common_types.dart';

extension CacheForExtension on Ref<Object?> {
  /// Keeps the provider alive for [duration].
  void cacheFor(Duration duration) {
    // Immediately prevent the state from getting destroyed.
    final link = keepAlive();
    // After duration has elapsed, we re-enable automatic disposal.
    final timer = Timer(duration, link.close);

    // Optional: when the provider is recomputed (such as with ref.watch),
    // we cancel the pending timer.
    onDispose(timer.cancel);
  }
}

extension AppDateTimeExtensionsOnInt on int {
  /// Considers given integer as milliseconds since epoch and converts to a DateTime object.
  DateTime get toDateTime => DateTime.fromMillisecondsSinceEpoch(this);
}

extension AppDateTimeExtensionsOnDate on DateTime {
  String get weekdayTwoLetterCode => Weekday.getTwoLetterWeekday(this);
  String get weekdayName => Weekday.fromId(weekday).weekdayName;
  DateTime get onlyDate => DateTime(year, month, day);

  /// Returns a string with the format 'yyyy-MM-dd' which is independant of time and only contains date.
  String get dateOnlyString => DateFormat('yyyy-MM-dd').format(this);
  DateTime get startOfDay => DateTime(year, month, day);
  bool get isMonday => weekday == DateTime.monday;
  bool get isTuesday => weekday == DateTime.tuesday;
  bool get isWednesday => weekday == DateTime.wednesday;
  bool get isThursday => weekday == DateTime.thursday;
  bool get isFriday => weekday == DateTime.friday;
  bool get isSaturday => weekday == DateTime.saturday;
  bool get isSunday => weekday == DateTime.sunday;
}

extension AppStringExtensions on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  Future<void> copyToClipboard() {
    return Clipboard.setData(ClipboardData(text: this));
  }

  bool get isNullOrEmpty => isEmpty || trim().isEmpty;

  /// URI regex picked from this site : https://regexr.com/37i6s
  /// Returns true if the string is a valid URL.
  bool get isUrl => RegExp(
          r'https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)')
      .hasMatch(this);
}

extension AppTextStyleExtensions on TextStyle {
  TextStyle withColor(Color color) {
    return copyWith(color: color);
  }
}

extension AppListExtension<T> on List<T> {
  T? getRandomElement() {
    if (isEmpty) {
      return null;
    }
    return this[Random().nextInt(length)];
  }
}
