String getTodayDate() {
  final now = DateTime.now();

  final year = now.year.toString();
  final month = now.month.toString().padLeft(2, '0');
  final day = now.day.toString().padLeft(2, '0');

  return "$year$month$day";
}

DateTime convertToDateTime(String yyyymmdd) {
  if (yyyymmdd.length != 8) {
    throw FormatException("Date must be in yyyymmdd format");
  }

  final year = int.parse(yyyymmdd.substring(0, 4));
  final month = int.parse(yyyymmdd.substring(4, 6));
  final day = int.parse(yyyymmdd.substring(6, 8));

  return DateTime(year, month, day);
}

String formatToYYYYMMDD(DateTime date) {
  final year = date.year.toString();
  final month = date.month.toString().padLeft(2, '0');
  final day = date.day.toString().padLeft(2, '0');

  return "$year$month$day";
}
