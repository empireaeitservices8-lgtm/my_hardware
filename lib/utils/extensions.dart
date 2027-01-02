import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

/// Convenience string utilities.
extension StringExtensions on String {
  String get capitalized {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }

  String get titleCase {
    if (trim().isEmpty) return this;
    return trim()
        .split(RegExp(r'\s+'))
        .map((word) => word.capitalized)
        .join(' ');
  }

  bool get isValidEmail => RegExp(
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
      ).hasMatch(trim());

  bool get isValidPhone => RegExp(r'^\+?[0-9]{7,15}$').hasMatch(trim());
}

/// Convenience nullable string utilities.
extension NullableStringExtensions on String? {
  bool get isNullOrEmpty => this == null || this!.trim().isEmpty;

  bool get isNotNullOrEmpty => !isNullOrEmpty;
}

/// Convenience DateTime formatting helpers.
extension DateTimeExtensions on DateTime {
  String format([String pattern = 'dd MMM yyyy']) =>
      DateFormat(pattern).format(this);

  String get timeFormatted => DateFormat('hh:mm a').format(this);

  bool isSameDay(DateTime other) =>
      year == other.year && month == other.month && day == other.day;
}

/// Convenience BuildContext accessors for theme and screen geometry.
extension BuildContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  Size get screenSize => MediaQuery.sizeOf(this);
  double get screenWidth => screenSize.width;
  double get screenHeight => screenSize.height;

  void unfocus() => FocusScope.of(this).unfocus();
}
