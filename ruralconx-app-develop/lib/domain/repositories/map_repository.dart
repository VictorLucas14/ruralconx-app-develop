import 'package:ruralconx/domain/entities/space.dart';

abstract class MapRepository {

  Future<List<Space>> getNearbySpaces(String country, String city);

}