import 'package:dartz/dartz.dart';
import 'package:ruralconx/data/repositories/services_repository_impl.dart';
import 'package:ruralconx/domain/entities/service.dart';
import 'package:ruralconx/domain/repositories/services_repository.dart';

class GetServicesUseCase {

  final ServicesRepository _repository = ServicesRepositoryImpl();

  Future<Either<Fail, List<Service>>> execute(String? spaceId) async {
    List<Service> list = await _repository.getServicesFromSpace(spaceId);
    return Right(list);
  }

}