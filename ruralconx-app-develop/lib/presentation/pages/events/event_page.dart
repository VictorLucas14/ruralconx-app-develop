import 'package:flutter/material.dart';
import 'package:ruralconx/domain/entities/event.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/styles.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';
import 'package:ruralconx/widgets/items/image_item.dart';
import 'package:ruralconx/widgets/page_indicator.dart';
import 'package:ruralconx/widgets/type_test.dart';

class EventPage extends StatefulWidget {

  final Event event;

  const EventPage({Key? key, required this.event}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _EventPageState();
}

class _EventPageState extends State<EventPage> {

  final PageController _imageController = PageController(
    initialPage: 0,
  );

  final ScrollController _facilitiesController = ScrollController();

  int _indicator = 0;

  void _onBackPressed() {
    Navigator.pop(context);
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
                child: PageIndicator(length: widget.event.images!.length, selected: _indicator)
              )
            ],
          ),
          _info(),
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
          itemCount: widget.event.images!.length,
          onPageChanged: (position) {
            setState(() {
              _indicator = position;
            });
          },
          itemBuilder: (context, index) {
            return ImageItem(image: widget.event.images![index]);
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
              TypeText(text: "€/día", textColor: AppColors.black, backgroundColor: AppColors.graySuperLight),
            ],
          ),
          const SizedBox(height: 10),
          Text(widget.event.name!, style: Styles.defaultExtraLargeBold(AppColors.black)),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(AppIcons.location, color: AppColors.gray),
              const SizedBox(width: 5),
              Text("${widget.event.street}, ${widget.event.city}", style: Styles.defaultNormal(AppColors.gray))
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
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
      child: Text(widget.event.description!.replaceAll("||", "\n\n")),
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
            onPressed: null,
            //onPressed: _onBookingPressed,
          ),
        ),
      ),
    );
  }

}
