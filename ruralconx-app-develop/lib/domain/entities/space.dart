import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ruralconx/domain/entities/opening_hour.dart';
import 'package:ruralconx/domain/entities/discount.dart';

class Space {

  String? id;
  String? name;
  String? description;
  String? street;
  String? zip;
  String? city;
  String? country;
  GeoPoint? location;
  int? type;
  double? rate;
  double? minPrice;
  List<Discount>? discounts;
  List<String>? images;
  List<String>? facilities;
  List<OpeningHour>? openingHours;

  Space(
      {this.id,
      this.name,
      this.description,
      this.street,
      this.zip,
      this.city,
      this.country,
      this.location,
      this.type,
      this.rate,
      this.minPrice,
      this.discounts,
      this.images,
      this.facilities,
      this.openingHours});

  factory Space.fromJson(String id, dynamic json) {
    List<String> images = [];
    json["images"].asMap().forEach((index, image) {
      images.add(image);
    });

    List<String> facilities = [];
    json["facilities"].asMap().forEach((index, facility) {
      facilities.add(facility);
    });

    List<OpeningHour> openingHours = [];
    json["openingHours"].asMap().forEach((index, openingHour) {
      openingHours.add(OpeningHour.fromJson(index, openingHour));
    });

    List<Discount> discountList = [];
    Map<String, dynamic> discountMap = (json["discounts"] as Map) as Map<String, dynamic>;
    discountMap.forEach((key, value) {
      discountList.add(Discount(int.parse(key), value.toDouble()));
    });
    discountList.sort((a, b) => a.numOfDays.compareTo(b.numOfDays));

    return Space(
        id: id,
        name: json["name"] as String? ?? '',
        description: json["description"] as String? ?? '',
        street: json["street"] as String? ?? '',
        zip: json["zip"] as String? ?? '',
        city: json["city"] as String? ?? '',
        country: json["country"] as String? ?? '',
        location: json["location"] as GeoPoint? ?? const GeoPoint(0,0),
        type: json["type"] as int? ?? 0,
        rate: json["rate"].toDouble() ?? 0,
        minPrice: json["minPrice"].toDouble() ?? 0,
        discounts: discountList,
        images: images,
        facilities: facilities,
        openingHours: openingHours,
    );
  }

  @override
  String toString() {
    return "$id → {name: $name, city: $city, type: $type, rate: $rate}";
  }

}
