class Booking {

  String? id;
  String? spaceId;
  String? spaceName;
  String? spaceImage;
  String? creationDate;
  String? reservationDate;
  String? userId;
  String? seatId;
  double? seatPrice;
  bool? isPaid;

  Booking(
      {this.id,
      this.spaceId,
      this.spaceName,
      this.spaceImage,
      this.creationDate,
      this.reservationDate,
      this.userId,
      this.seatId,
      this.seatPrice,
      this.isPaid});

  factory Booking.fromJson(String id, dynamic json) {
    return Booking(
      id: id,
      spaceId: json["spaceId"] as String? ?? '',
      spaceName: json["spaceName"] as String? ?? '',
      spaceImage: json["spaceImage"] as String? ?? '',
      creationDate: json["creationDate"] as String? ?? '',
      reservationDate: json["reservationDate"] as String? ?? '',
      userId: json["userId"] as String? ?? '',
      seatId: json["seatId"] as String? ?? '',
      //seatPrice: json["seatPrice"].toDouble() ?? '' as double?,
      isPaid: json["isPaid"] as bool? ?? false,
    );
  }

  @override
  String toString() {
    return "$id → {spaceName: $spaceName, userId: $userId}";
  }

}
