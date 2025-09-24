class Day {

  DateTime date;
  List<int> offers;
  bool isSelected;

  Day(this.date, this.offers, this.isSelected);

  @override
  String toString() {
    return "${date.day}/${date.month}/${date.year}";
  }

}