class ManipuriDate {
  final DateTime date;
  final bool isThaban;
  final String? festivalName;
  final String? manipuriDayName;
  final int lunarDay;
  final String lunarMonth;

  ManipuriDate({
    required this.date,
    this.isThaban = false,
    this.festivalName,
    this.manipuriDayName,
    required this.lunarDay,
    required this.lunarMonth,
  });
}
