void main() {
  Holiday h1 = Holiday("Independence Day", 4, "July");
  Holiday h2 = Holiday("Christmas", 25, "December");
  Holiday h3 = Holiday("New Year", 1, "January");

  print(h1.inSameMonth(h1, h2));
  
  List<Holiday> holidays = [h1, h2, h3];
  print(h1.avgDate(holidays));

  
}

class Holiday {
  String name;
  int day;
  String month;

  Holiday(this.name, this.day, this.month);

  bool inSameMonth(Holiday h1, Holiday h2) {
    if (h1.month == h2.month) {
      return true;
    } else {
      return false;
    }
  }

  double avgDate(List<Holiday> holidays) {
    int sum = 0;
    for(int i = 0 ; i < holidays.length ; i++){
      sum += holidays[i].day;
    }
    double avg = sum / holidays.length;
    return avg;
  }
}
