import 'package:dartz/dartz.dart';
import 'package:ruralconx/data/repositories/payment_repository_impl.dart';
import 'package:ruralconx/domain/repositories/payment_repository.dart';

class CleanCartUseCase {

  final PaymentRepository _repository = PaymentRepositoryImpl();

  Future<Either<Fail, bool>> execute() async {
    //List<Seat> list = await _repository.getSeatsFromSpace(spaceId);
    await Future.delayed(const Duration(seconds: 2));
    return const Right(true);
  }

}