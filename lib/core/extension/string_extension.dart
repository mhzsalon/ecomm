extension StringExtension on String {
  /// Capitalizes the first letter of the string and lowercases the rest.
  String get capitalizeFirstLetter {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }

  /// Capitalizes the first letter of each word.
  String get toTitleCase {
    if (trim().isEmpty) return this;
    return split(' ').map((word) => word.capitalizeFirstLetter).join(' ');
  }

  String get initialsFromName {
    final parts = trim().split(RegExp(r'\s+')).where((e) => e.isNotEmpty);
    if (parts.isEmpty) return 'U';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}
