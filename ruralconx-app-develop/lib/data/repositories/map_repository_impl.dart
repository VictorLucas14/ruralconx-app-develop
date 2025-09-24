import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/domain/repositories/map_repository.dart';

class MapRepositoryImpl implements MapRepository {

  final FirebaseFirestore db = FirebaseFirestore.instance;

  @override
  Future<List<Space>> getNearbySpaces(String country, String city) async {
    List<Space> result = [];

    await db.collection("spaces").get().then((event) {
      for (var doc in event.docs) {
        result.add(Space.fromJson(doc.id, doc.data()));
      }
    });

    return result;
  }

}