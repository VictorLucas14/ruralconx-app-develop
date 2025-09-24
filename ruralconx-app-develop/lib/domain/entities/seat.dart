class Seat {

  String? id;
  String? name;
  String? description;
  String? image;
  double? price;
  double? discount;
  int? amount;
  List<DateTime>? selectedDays;
  List<DateTime>? occupiedDays;

  Seat({this.id, this.name, this.description, this.image, this.price, this.discount, this.amount, this.selectedDays, this.occupiedDays});

  factory Seat.fromJson(String id, dynamic json) {
    return Seat(
      id: id,
      name: json["name"] as String? ?? '',
      description: json["description"] as String? ?? '',
      image: json["image"] as String? ?? '',
      price: json["price"].toDouble() ?? 0,
      amount: json["amount"] as int? ?? 0,
      discount: 0,
      selectedDays: [],
      occupiedDays: []
    );
  }

  @override
  String toString() {
    return name!;
  }

}