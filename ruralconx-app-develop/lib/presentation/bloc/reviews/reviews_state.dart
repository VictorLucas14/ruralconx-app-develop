part of 'reviews_bloc.dart';

abstract class ReviewsState extends Equatable {

  const ReviewsState();

  @override
  List<Object?> get props => [];
}

/// GET REVIEWS

class GetReviewsLoading extends ReviewsState { }

class GetReviewsFailure extends ReviewsState { }

class GetReviewsSuccess extends ReviewsState {

  final List<Review>? reviews;

  const GetReviewsSuccess({this.reviews});

  @override
  List<Object?> get props => [reviews];
}

/// GET RATINGS

class GetRatingsLoading extends ReviewsState { }

class GetRatingsFailure extends ReviewsState { }

class GetRatingsSuccess extends ReviewsState {

  final List<double>? ratings;

  const GetRatingsSuccess({this.ratings});

  @override
  List<Object?> get props => [ratings];
}
