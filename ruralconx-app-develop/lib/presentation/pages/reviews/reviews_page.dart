import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/domain/entities/review.dart';
import 'package:ruralconx/presentation/bloc/reviews/reviews_bloc.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/log.dart';
import 'package:ruralconx/utils/mock.dart';
import 'package:ruralconx/widgets/items/review_item.dart';

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class ReviewsPage extends StatefulWidget {

  final Space space;

  const ReviewsPage({Key? key, required this.space}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _ReviewsPageState();
}

class _ReviewsPageState extends State<ReviewsPage> {

  late BuildContext _reviewsBloc;
  List<Review>? reviews = [];
  List<double>? ratings = [0, 0, 0, 0, 0];

/// ----------------------------------------------------------------------------
/// LISTENER
/// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => ReviewsBloc()..add(const GetReviews()))
        ],
        child: BlocListener<ReviewsBloc, ReviewsState>(
          listener: (context, state) {
            Log.state(context, state);
            _reviewsBloc = context;

            if (state is GetReviewsLoading) {

            } else if (state is GetReviewsFailure) {

            } else if (state is GetReviewsSuccess) {
              setState(() {
                reviews = state.reviews;
              });
              _reviewsBloc.read<ReviewsBloc>().add(const GetRatings());
            }

            else if (state is GetRatingsLoading) {

            } else if (state is GetRatingsFailure) {

            } else if (state is GetRatingsSuccess) {
              setState(() {
                ratings = state.ratings;
              });
            }
          },
          child: Scaffold(
            appBar: _appBar() as PreferredSizeWidget?,
            body: Column(
              children: [
                _header(),
                const SizedBox(height: 20),
                _list(),
              ],
            ),
          ),
        ));
  }

/// ----------------------------------------------------------------------------
/// VIEW
/// ----------------------------------------------------------------------------

  Widget _appBar() {
    return AppBar(
        elevation: 0,
        backgroundColor: AppColors.transparent,
        leading: IconButton(
            icon: const Icon(AppIcons.back, color: AppColors.black),
            onPressed: () {
              Navigator.pop(context);
            }),
        title: Text(
          widget.space.name!,
          style: const TextStyle(color: AppColors.black),
        ));
  }

  Widget _header() {
    return SizedBox(
      height: 80,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Text("${widget.space.rate! / 10}",
                  style: const TextStyle(fontSize: 30)),
            ),
            Expanded(
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _progressBar(ratings![4]),
                    _progressBar(ratings![3]),
                    _progressBar(ratings![2]),
                    _progressBar(ratings![1]),
                    _progressBar(ratings![0]),
                  ]),
            )
          ],
        ),
      ),
    );
  }

  Widget _progressBar(double value) {
    return LinearProgressIndicator(
      value: value,
      backgroundColor: AppColors.grayLight,
      color: AppColors.yellow,
    );
  }

  Widget _list() {
    return Expanded(
      child: ListView.builder(
          controller: ScrollController(),
          itemCount: reviews!.length,
          scrollDirection: Axis.vertical,
          itemBuilder: (context, index) {
            return ReviewItem(review: Mock.getReviews()[index]);
          }),
    );
  }
}
