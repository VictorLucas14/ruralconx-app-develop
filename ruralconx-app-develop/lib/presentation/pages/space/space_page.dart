import 'package:flutter/material.dart';
import 'package:ruralconx/data/datasource/local/facilities_database.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/presentation/pages/create_booking/create_booking_page.dart';
import 'package:ruralconx/presentation/pages/reviews/reviews_page.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/mapper.dart';
import 'package:ruralconx/utils/styles.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';
import 'package:ruralconx/widgets/items/facility_item.dart';
import 'package:ruralconx/widgets/items/image_item.dart';
import 'package:ruralconx/widgets/page_indicator.dart';
import 'package:ruralconx/widgets/stars.dart';
import 'package:ruralconx/widgets/type_test.dart';

class SpacePage extends StatefulWidget {

  final Space spaces;

  const SpacePage({Key? key, required this.spaces}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _SpacePageState();
}

class _SpacePageState extends State<SpacePage> {

  final PageController _imageController = PageController(
    initialPage: 0,
  );

  final ScrollController _facilitiesController = ScrollController();

  int _indicator = 0;

  void _onBackPressed() {
    Navigator.pop(context);
  }

  void _onReviewPressed() {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => ReviewsPage(space: widget.spaces)),
    );
  }

  void _onBookingPressed() {
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (context) => CreateBookingPage(space: widget.spaces)),
    );
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _imageController.dispose();
    _facilitiesController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: double.infinity,
        child: Container(
          color: AppColors.white,
          child: Stack(
            children: [
              _scrollView(),
              _topButtons(),
              _button()
            ],
          ),
        ),
      ),
    );
  }

  Widget _scrollView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Stack(
            children: [
              _images(),
              Positioned(
                bottom: 10,
                left: 0,
                right: 0,
                child: PageIndicator(length: widget.spaces.images!.length, selected: _indicator)
              )
            ],
          ),
          _info(),
          Visibility(
              visible: widget.spaces.facilities!.isNotEmpty, child: _facilities()),
          _line(),
          _description(),
          const SizedBox(height: 100)
        ],
      ),
    );
  }

  Widget _topButtons() {
    return SafeArea(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: GestureDetector(
                onTap: _onBackPressed,
                child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(35)),
                    child: Container(
                      width: 35,
                      height: 35,
                      color: AppColors.white,
                      child: const Center(
                        child:  Icon(AppIcons.arrow_left, color: AppColors.black)
                        ),
                      ),
                    )
                ),
          )
          //TextButton(onPressed: null, child: Icon(AppIcons.star))
        ],
      ),
    );
  }

  Widget _images() {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.5,
      width: double.infinity,
      child: PageView.builder(
          controller: _imageController,
          itemCount: widget.spaces.images!.length,
          onPageChanged: (position) {
            setState(() {
              _indicator = position;
            });
          },
          itemBuilder: (context, index) {
            return ImageItem(image: widget.spaces.images![index]);
          }),
    );
  }

  Widget _info() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TypeText(text: Mapper.getSpaceTypeFromId(widget.spaces.type)),
              //TypeText(text: widget.spaces.prices.first.value.toString() + "€/día", textColor: AppColors.black, backgroundColor: AppColors.graySuperLight),
            ],
          ),
          const SizedBox(height: 10),
          Text(widget.spaces.name!, style: Styles.defaultExtraLargeBold(AppColors.black)),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(AppIcons.location, color: AppColors.gray),
              const SizedBox(width: 5),
              Text("${widget.spaces.street}, ${widget.spaces.city}", style: Styles.defaultNormal(AppColors.gray))
            ],
          ),
          const SizedBox(height: 10),
          GestureDetector(
            child: Stars(value: widget.spaces.rate, onPressed: null),
            onTap: _onReviewPressed,
          )
        ],
      ),
    );
  }

  Widget _facilities() {
    return SizedBox(
      height: 35,
      child: ListView.builder(
          controller: _facilitiesController,
          itemCount: widget.spaces.facilities!.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return FacilityItem(
                facility: FacilitiesDatabase.getFacility(widget.spaces.facilities![index]),
                isFirst: index == 0,
                isLast: index == widget.spaces.facilities!.length - 1);
          }),
    );
  }

  Widget _line() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
      child: Container(
        height: 1,
        width: double.infinity,
        color: AppColors.grayLight,
      ),
    );
  }

  Widget _description() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(widget.spaces.description!.replaceAll("||", "\n\n")),
    );
  }

  Widget _button() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: SizedBox(
          width: double.infinity,
          child: RoundedButton(
            text: "Reservar",
            color: AppColors.blue,
            onPressed: _onBookingPressed,
          ),
        ),
      ),
    );
  }

}
