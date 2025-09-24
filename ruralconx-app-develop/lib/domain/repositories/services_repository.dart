import 'package:ruralconx/domain/entities/service.dart';

abstract class ServicesRepository {

  Future<List<Service>> getServicesFromSpace(String? spaceId);

}