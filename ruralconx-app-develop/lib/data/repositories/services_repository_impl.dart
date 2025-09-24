import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ruralconx/domain/entities/service.dart';
import 'package:ruralconx/domain/repositories/services_repository.dart';

class ServicesRepositoryImpl implements ServicesRepository {

  final FirebaseFirestore db = FirebaseFirestore.instance;

  @override
  Future<List<Service>> getServicesFromSpace(String? spaceId) async {
    List<Service> result = [];

    await db.collection("spaces/$spaceId/services").get().then((event) {
      for (var doc in event.docs) {
        result.add(Service.fromJson(doc.id, doc.data()));
      }
    });

    return result;
  }

}