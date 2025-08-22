// lib/utils/date_utils.dart
import 'package:intl/intl.dart';

String formatEventDate(String dateString) {
  try {
    final DateTime dateTime = DateTime.parse(dateString);
    final DateFormat formatter = DateFormat('dd MMMM yyyy HH:mm', 'fr_FR');
    return formatter.format(dateTime);
  } catch (e) {
    // Gère le cas où la date est invalide
    return dateString.split('T')[0];
  }
}

