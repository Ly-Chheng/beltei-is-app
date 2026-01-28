import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';

class FormateDate {
  static String formatDateTime(String dateString) {
    DateTime dateTime = DateTime.parse(dateString);
    String formatDate = DateFormat('EEE,dd-MM-yyyy', 'en_US').format(dateTime);
    return formatDate;
  }

  static DateTime today() {
    var today = DateTime.now();
    return today;
  }

  static DateTime tomorrow() {
    var now = DateTime.now();
    var tomorrow = DateTime(now.year, now.month, now.day + 1);
    return tomorrow;
  }

  static DateTime nextWeek() {
    var now = DateTime.now();
    var nextWeek = now.add(const Duration(days: 7));
    return nextWeek;
  }

  static DateTime nextMonth() {
    var now = DateTime.now();
    var nextMonth = DateTime(now.year, now.month + 1, now.day);
    return nextMonth;
  }

  String formatDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  static String? formatAccountNumber(dynamic value) {
    var bufferString = StringBuffer();
    for (int i = 0; i < value.length; i++) {
      bufferString.write(value[i]);
      var nonZeroIndexValue = i + 1;
      if (nonZeroIndexValue % 3 == 0 && nonZeroIndexValue != value.length) {
        bufferString.write('');
      }
    }
    return bufferString.toString();
  }
}

/// =============
///  FORMAT DATE
/// =============
/// =============
///  FORMAT DATE
/// =============
String formatCreatedAt(String date, {bool showTime = true}) {
  final storage = GetStorage();

  String lang = storage.read('langCode') ?? 'km';
  String country = storage.read('countryCode') ?? 'KH';

  if (lang == 'cn') lang = 'zh';
  final localeString = "${lang}_$country";

  late DateTime dateTime;

  // Always parse in English
  if (date.contains(':')) {
    // Example: 15-Jan-2026 10:30:00 AM
    dateTime = DateFormat('dd-MMM-yyyy hh:mm:ss aa', 'en').parse(date);
  } else {
    // Example: Jan 15, 2026 OR Jan 15,2026
    final cleanDate = date.replaceAll(', ', ',');
    dateTime = DateFormat('MMM dd,yyyy', 'en').parse(cleanDate);
  }

  // 🇰🇭 Khmer
  if (lang == 'km') {
    final khmerPeriod = _getKhmerTimePeriod(dateTime);
    final dateFormat = showTime ? DateFormat('MMMM dd, yyyy - hh:mm', 'km_KH') : DateFormat('MMMM dd, yyyy', 'km_KH');

    return showTime ? '${dateFormat.format(dateTime)} $khmerPeriod' : dateFormat.format(dateTime);
  }

  // 🌍 Others
  final outputFormat = showTime ? DateFormat('MMMM dd, yyyy - hh:mm a', localeString) : DateFormat('MMMM dd, yyyy', localeString);

  return outputFormat.format(dateTime);
}

/// ======================
///  GET KHMER TIME PERIOD
/// ======================
String _getKhmerTimePeriod(DateTime dateTime) {
  final hour = dateTime.hour;

  if (hour >= 5 && hour < 12) {
    return 'ព្រឹក';
  } else if (hour >= 12 && hour < 17) {
    return 'រសៀល';
  } else if (hour >= 17 && hour < 21) {
    return 'ល្ងាច';
  } else {
    return 'យប់';
  }
}
