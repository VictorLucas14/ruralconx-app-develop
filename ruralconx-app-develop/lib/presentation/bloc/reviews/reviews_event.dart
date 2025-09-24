part of 'reviews_bloc.dart';

abstract class ReviewsEvent extends Equatable {

  const ReviewsEvent();

  @override
  List<Object> get props => [];
}

class GetReviews extends ReviewsEvent {

  const GetReviews();

  @override
  List<Object> get props => [];
}

class GetRatings extends ReviewsEvent {

  const GetRatings();

  @override
  List<Object> get props => [];
}
