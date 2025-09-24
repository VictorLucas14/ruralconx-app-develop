import 'package:dartz/dartz.dart';
import 'package:ruralconx/domain/entities/review.dart';
import 'package:ruralconx/utils/mock.dart';

class GetReviewsUseCase {

  Future<Either<Fail, List<Review>>> execute() async {
    await Future.delayed(const Duration(seconds: 1));
    return Right(Mock.getReviews());
  }

}