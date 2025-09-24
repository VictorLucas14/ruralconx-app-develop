import 'package:cloud_firestore/cloud_firestore.dart';

class Event {

  String? id;
  String? name;
  String? description;
  String? spaceId;
  String? spaceName;
  List<String>? images;
  Timestamp? date;
  int? duration;
  GeoPoint? location;
  String? street;
  String? city;
  String? tags;
  int? members;

  Event({this.id,
      this.name,
      this.description,
      this.spaceId,
      this.spaceName,
      this.images,
      this.date,
      this.duration,
      this.location,
      this.street,
      this.city,
      this.tags,
      this.members});

  factory Event.fromJson(String id, dynamic json) {
    List<String> images = [];
    json["images"].asMap().forEach((index, image) {
      images.add(image);
    });

    return Event(
      id: id,
      name: json["name"] as String? ?? '',
      description: json["description"] as String? ?? '',
      spaceId: json["spaceId"] as String? ?? '',
      spaceName: json["spaceName"] as String? ?? '',
      images: images,
      date: json["date"] as Timestamp? ?? '' as Timestamp?,
      location: json["location"] as GeoPoint? ?? const GeoPoint(0,0),
      duration: json["duration"] as int? ?? 0,
      street: json["street"] as String? ?? '',
      city: json["city"] as String? ?? '',
      tags: json["tags"] as String? ?? '',
      members: json["members"] as int? ?? 0,
    );
  }

  @override
  String toString() {
    return name!;
  }

}