import 'package:dartz/dartz.dart';
import 'package:ruralconx/data/repositories/map_repository_impl.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/domain/repositories/map_repository.dart';

class GetNearbySpacesUseCase {

  final MapRepository _repository = MapRepositoryImpl();

  Future<Either<Fail, List<Space>>> execute(String city, String country) async {
    List<Space> list = await _repository.getNearbySpaces(city, country);
    return Right(list);
  }

}