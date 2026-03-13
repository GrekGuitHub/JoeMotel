import 'package:intl/intl.dart';

// String Extensions
extension StringExtensions on String {
  /// Capitalize first letter
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
  
  /// Capitalize each word
  String capitalizeWords() {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalize()).join(' ');
  }
  
  /// Check if string is email
  bool get isEmail {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(this);
  }
  
  /// Check if string is phone number
  bool get isPhone {
    final cleanPhone = replaceAll(RegExp(r'[^\d]'), '');
    return cleanPhone.length >= 9;
  }
  
  /// Format phone number (Cameroon)
  String formatPhone() {
    final cleanPhone = replaceAll(RegExp(r'[^\d]'), '');
    
    if (cleanPhone.length == 9) {
      // Format: 6XX XX XX XX
      return '${cleanPhone.substring(0, 3)} ${cleanPhone.substring(3, 5)} ${cleanPhone.substring(5, 7)} ${cleanPhone.substring(7)}';
    } else if (cleanPhone.length == 12 && cleanPhone.startsWith('237')) {
      // Format: 237 6XX XX XX XX
      return '237 ${cleanPhone.substring(3, 6)} ${cleanPhone.substring(6, 8)} ${cleanPhone.substring(8, 10)} ${cleanPhone.substring(10)}';
    }
    
    return this;
  }
  
  /// Truncate string
  String truncate(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}$suffix';
  }
}

// DateTime Extensions
extension DateTimeExtensions on DateTime {
  /// Format date (dd/MM/yyyy)
  String formatDate() {
    return DateFormat('dd/MM/yyyy').format(this);
  }
  
  /// Format date (dd MMMM yyyy)
  String formatDateLong() {
    return DateFormat('dd MMMM yyyy', 'fr_FR').format(this);
  }
  
  /// Format time (HH:mm)
  String formatTime() {
    return DateFormat('HH:mm').format(this);
  }
  
  /// Format date and time (dd/MM/yyyy HH:mm)
  String formatDateTime() {
    return DateFormat('dd/MM/yyyy HH:mm').format(this);
  }
  
  /// Format date and time (dd MMM yyyy, HH:mm)
  String formatDateTimeLong() {
    return DateFormat('dd MMM yyyy, HH:mm', 'fr_FR').format(this);
  }
  
  /// Check if date is today
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
  
  /// Check if date is tomorrow
  bool get isTomorrow {
    final tomorrow = DateTime.now().add(const Duration(days: 1));
    return year == tomorrow.year && month == tomorrow.month && day == tomorrow.day;
  }
  
  /// Check if date is yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year && month == yesterday.month && day == yesterday.day;
  }
  
  /// Get relative time (il y a 2 jours, etc.)
  String get relativeTime {
    final now = DateTime.now();
    final difference = now.difference(this);
    
    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return 'il y a $years ${years == 1 ? 'an' : 'ans'}';
    } else if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return 'il y a $months mois';
    } else if (difference.inDays > 0) {
      return 'il y a ${difference.inDays} ${difference.inDays == 1 ? 'jour' : 'jours'}';
    } else if (difference.inHours > 0) {
      return 'il y a ${difference.inHours} ${difference.inHours == 1 ? 'heure' : 'heures'}';
    } else if (difference.inMinutes > 0) {
      return 'il y a ${difference.inMinutes} ${difference.inMinutes == 1 ? 'minute' : 'minutes'}';
    } else {
      return 'à l\'instant';
    }
  }
  
  /// Format for API (yyyy-MM-dd)
  String toApiFormat() {
    return DateFormat('yyyy-MM-dd').format(this);
  }
  
  /// Copy with time set to midnight
  DateTime get dateOnly {
    return DateTime(year, month, day);
  }
}

// Number Extensions
extension IntExtensions on int {
  /// Format number with thousand separators
  String formatNumber() {
    return NumberFormat('#,###', 'fr_FR').format(this);
  }
  
  /// Format as currency (FCFA)
  String formatCurrency() {
    return '${formatNumber()} FCFA';
  }
}

extension DoubleExtensions on double {
  /// Format number with thousand separators
  String formatNumber() {
    return NumberFormat('#,###.##', 'fr_FR').format(this);
  }
  
  /// Format as currency (FCFA)
  String formatCurrency() {
    return '${formatNumber()} FCFA';
  }
}

// List Extensions
extension ListExtensions<T> on List<T> {
  /// Get first element or null
  T? get firstOrNull {
    if (isEmpty) return null;
    return first;
  }
  
  /// Get last element or null
  T? get lastOrNull {
    if (isEmpty) return null;
    return last;
  }
}