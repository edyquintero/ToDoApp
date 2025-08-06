class AppDateUtils {
  static String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  static String getMonthName(int month) {
    switch (month) {
      case 1: return 'Enero';
      case 2: return 'Febrero';
      case 3: return 'Marzo';
      case 4: return 'Abril';
      case 5: return 'Mayo';
      case 6: return 'Junio';
      case 7: return 'Julio';
      case 8: return 'Agosto';
      case 9: return 'Septiembre';
      case 10: return 'Octubre';
      case 11: return 'Noviembre';
      case 12: return 'Diciembre';
      default: return 'Mes';
    }
  }

  static String getWeekKey(DateTime date) {
    final startOfWeek = date.subtract(Duration(days: date.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));
    
    final startDay = startOfWeek.day;
    final startMonth = getMonthName(startOfWeek.month);
    final startYear = startOfWeek.year;
    
    final endDay = endOfWeek.day;
    final endMonth = getMonthName(endOfWeek.month);
    final endYear = endOfWeek.year;
    
    if (startMonth == endMonth && startYear == endYear) {
      return 'Semana del $startDay al $endDay de $startMonth $startYear';
    } else {
      return 'Semana del $startDay de $startMonth al $endDay de $endMonth $endYear';
    }
  }
} 