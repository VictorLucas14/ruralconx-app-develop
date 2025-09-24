import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:ruralconx/domain/entities/review.dart';
import 'package:ruralconx/domain/usecases/reviews/get_ratings_usecase.dart';
import 'package:ruralconx/domain/usecases/reviews/get_reviews_usecase.dart';
import 'package:ruralconx/utils/log.dart';

part 'reviews_event.dart';
part 'reviews_state.dart';

class ReviewsBloc extends Bloc<ReviewsEvent, ReviewsState> {

  final GetReviewsUseCase _getReviewsUseCase = GetReviewsUseCase();
  final GetRatingsUseCase _getRatingsUseCase = GetRatingsUseCase();

  ReviewsBloc(): super(GetReviewsLoading()) {
    on<GetReviews>(_onGetReviews);
    on<GetRatings>(_onGetRatings);
  }

  Future<void> _onGetReviews(GetReviews event, Emitter<ReviewsState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(GetReviewsLoading());
    try {
      final result = await _getReviewsUseCase.execute();
      result.fold(
          (failure) {
            emit(GetReviewsFailure());
          },
          (reviews) {
            emit(GetReviewsSuccess(reviews: reviews));
          }
      );
    } catch (error) {
      Log.info("Error in _onGetReviews: " + error.toString());
      emit(GetReviewsFailure());
    }
  }

  Future<void> _onGetRatings(GetRatings event, Emitter<ReviewsState> emit) async {
    Log.event(runtimeType.toString(), event.toString());
    emit(GetRatingsLoading());
    try {
      final result = await _getRatingsUseCase.execute();
      result.fold(
          (failure) {
            emit(GetRatingsFailure());
          },
          (ratings) {
            emit(GetRatingsSuccess(ratings: ratings));
          }
      );
    } catch (error) {
      Log.info("Error in _onGetRatings: " + error.toString());
      emit(GetRatingsFailure());
    }
  }

}
