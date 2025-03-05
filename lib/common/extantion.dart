import 'package:intl/intl.dart';

extension DateTimeFormat on DateTime {
  String formatDateFromDateTime() {
    final formattedDate = DateFormat('dd MMM yyyy').format(this);
    return formattedDate;
  }
  String chatMsgFormattedDateTime() {
    final formattedDate = DateFormat('hh:mm a').format(this);
    return formattedDate;
  }
}
extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }
}

extension Ext on Object?{
  bool get isNull => this == null;
  bool get isNotNull => this != null;

}