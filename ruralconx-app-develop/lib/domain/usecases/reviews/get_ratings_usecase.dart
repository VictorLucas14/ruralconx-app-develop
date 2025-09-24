import 'package:dartz/dartz.dart';

class GetRatingsUseCase {

  Future<Either<Fail, List<double>>> execute() async {
    await Future.delayed(const Duration(seconds: 1));
    return const Right([0.7, 0.5, 0.2, 0.3, 0.8]);
  }

}