class HijriDate {
  final int year, month, day;
  const HijriDate(this.year, this.month, this.day);
  static const _months = [
    'محرم','صفر','ربيع الأول','ربيع الآخر','جمادى الأولى','جمادى الآخرة',
    'رجب','شعبان','رمضان','شوال','ذو القعدة','ذو الحجة'
  ];
  String get monthName => _months[month - 1];
  @override
  String toString() => '$day $monthName $year هـ';
}
class HijriService {
  static HijriDate fromGregorian(DateTime date) {
    int day = date.day, month = date.month, year = date.year;
    int m = month, y = year;
    if (m < 3) { y -= 1; m += 12; }
    int a = (y / 100).floor();
    int b = 2 - a + (a / 4).floor();
    if (y < 1583) b = 0;
    if (y == 1582 && (m > 10 || (m == 10 && day > 15))) b = -10;
    int jd = (365.25 * (y + 4716)).floor() +
        (30.6001 * (m + 1)).floor() + day + b - 1524;
    int l = jd - 1948440 + 10632;
    int n = ((l - 1) / 10631).floor();
    l = l - 10631 * n + 354;
    int j = ((10985 - l) / 5316).floor() * ((50 * l) / 17719).floor() +
        (l / 5670).floor() * ((43 * l) / 15238).floor();
    l = l - ((30 - j) / 15).floor() * ((17719 * j) / 50).floor() -
        (j / 16).floor() * ((15238 * j) / 43).floor() + 29;
    int hm = ((24 * l) / 709).floor();
    int hd = l - (709 * hm / 24).floor();
    int hy = 30 * n + j - 30;
    return HijriDate(hy, hm, hd);
  }
}
