import 'package:flutter/material.dart';
import 'package:ruralconx/utils/mapper.dart';

class Service {

  String? id;
  String? title;
  String? description;
  String? image;
  double? price;
  IconData? icon;
  int? amount;

  Service({this.id, this.title, this.description, this.image, this.price, this.icon, this.amount});

  factory Service.fromJson(String id, dynamic json) {
    return Service(
      id: id,
      title: json["title"] as String? ?? '',
      description: json["description"] as String? ?? '',
      image: json["image"] as String? ?? '',
      price: json["price"] as double? ?? 0,
      icon: Mapper.getIconFromOffer(json["type"] as int?),
      amount: 0,
    );
  }

  @override
  String toString() {
    return "$id → {title: $title, price: $price}";
  }

}