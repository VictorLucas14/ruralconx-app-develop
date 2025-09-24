import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/domain/entities/environment.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/presentation/bloc/user/user_bloc.dart';
import 'package:ruralconx/presentation/pages/home/next_booking_card.dart';
import 'package:ruralconx/presentation/pages/space/space_page.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/log.dart';
import 'package:ruralconx/utils/mock.dart';
import 'package:ruralconx/utils/session.dart';
import 'package:ruralconx/widgets/categories_tab.dart';
import 'package:ruralconx/widgets/items/category_item.dart';
import 'package:ruralconx/widgets/items/featured_item.dart';
import 'package:ruralconx/widgets/items/news_item.dart';
import 'package:ruralconx/widgets/page_indicator.dart';
import 'package:ruralconx/widgets/search_bar.dart' as ruralconx;

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  late BuildContext _userBloc;
  late List<Space> _currentList;
  late List<String> _offerList;
  int _indicator = 0;

  bool _recommendedActive = true,
      _recentActive = false,
      _bestRatedActive = false,
      _othersActive = false;

  final TextEditingController _searchController = TextEditingController();
  final PageController _controller = PageController(
    viewportFraction: 1,
    initialPage: 0,
  );

  void _onCategoryPressed(int id) {
    setState(() {
      _recommendedActive = false;
      _recentActive = false;
      _bestRatedActive = false;
      _othersActive = false;

      switch (id) {
        case 0:
          _recommendedActive = true;
          break;
        case 1:
          _recentActive = true;
          break;
        case 2:
          _bestRatedActive = true;
          break;
        case 3:
          _othersActive = true;
          break;
      }
    });
  }

  void _onSpacePressed(Space space) {
    Navigator.push(context,
      MaterialPageRoute(builder: (context) => SpacePage(spaces: space)),
    );
  }

  void _onOfferPressed() {

  }

  @override
  void initState() {
    super.initState();
    _currentList = Mock.getSpaces();
    _offerList = Mock.getNews();
  }

  @override
  void dispose() {
    super.dispose();
    _controller.dispose();
  }

/// ----------------------------------------------------------------------------
/// LISTENER
/// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => UserBloc()..add(GetUser(id: Session.profile.id))),
        ],
        child: MultiBlocListener(
          listeners: [
            BlocListener<UserBloc, UserState>(listener: (context, state) {
              Log.state(context, state);
              _userBloc = context;

              /// Get User
              if (state is GetUserLoading) {

              } else if (state is GetUserFailure) {

              } else if (state is GetUserSuccess) {
                setState(() {
                  Session.profile = state.user;
                });
                if (Session.profile.gender!.isEmpty || Session.profile.location!.isEmpty
                    || Session.profile.image!.isEmpty || Session.profile.sector!.isEmpty) {
                  //TODO: descomentar
                  /*if (!Session.completeDialogShowed) {
                    //Session.completeDialogShowed = true;
                    LongConfirmationDialog(context, AppIcons.profile, "Perfil incompleto", "Completa tu perfil para acceder a más funcionalidades", onAccept: () {
                      Navigator.push(context,
                        MaterialPageRoute(builder: (context) => const CompletePage()),
                      );
                    }).show();
                  }*/
                }
              }
            })
          ],
          child: _screen(),
        ),
    );
  }

/// ----------------------------------------------------------------------------
/// VIEW
/// ----------------------------------------------------------------------------

  Widget _screen() {
    return SizedBox(
      height: double.infinity,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Visibility(
                visible: !Session.environment.isWeb,
                child: AppBar(
                    elevation: 0,
                    backgroundColor: AppColors.transparent,
                    title: Padding(
                      padding: const EdgeInsets.only(left: 5),
                      child: Text(
                        "Hola!",
                        style: const TextStyle(color: AppColors.black),
                      ),
                    )),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    double maxWidth = constraints.maxWidth > 750 ? 750 : constraints.maxWidth;
                    return Center(
                      child: SizedBox(
                        width: maxWidth,
                        child: ruralconx.SearchBar(
                          hint: 'Busca un coworking...',
                          controller: _searchController,
                        ),
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20,10,20,0),
                child: NextBookingCard(
                  booking: Booking(spaceName: "Go Robot", reservationDate: "Mañana · 08:00 - 17:00", spaceImage: "https://www.winnershtriangle.co.uk/wp-content/uploads/2023/06/WT-banner-1024x680.jpg"),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: CategoriesTab(
                  categories: [
                    const SizedBox(width: 10),
                    CategoryItem(title: "Recomendados", isActive: _recommendedActive, onPressed: () => _onCategoryPressed(0)),
                    CategoryItem(title: "Recientes", isActive: _recentActive, onPressed: () => _onCategoryPressed(1)),
                    CategoryItem(title: "Mejor valorados", isActive: _bestRatedActive, onPressed: () => _onCategoryPressed(2)),
                    CategoryItem(title: "Otros", isActive: _othersActive, onPressed: () => _onCategoryPressed(3)),
                    const SizedBox(width: 10),
                  ],
                ),
              ),
              _featured(),
              _offers(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _featured() {
    return SizedBox(
      width: double.infinity,
      height: 250,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          itemCount: _currentList.length,
          itemBuilder: (context, index) {
            return FeaturedItem(
                space: _currentList[index],
                isLast: index == _currentList.length - 1,
                onPressed: () => _onSpacePressed(_currentList[index]));
          }
      ),
    );
  }

  Widget _offers() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(25, 20, 20, 10),
          child: Text("Ofertas & Descuentos"),
        ),
        SizedBox(
          height: 200,
          child: PageView.builder(
              controller: _controller,
              physics: const BouncingScrollPhysics(),
              itemCount: _offerList.length,
              onPageChanged: (position) {
                setState(() {
                  _indicator = position;
                });
              },
              itemBuilder: (context, index) {
                return NewsItem(
                    image: _offerList[index],
                    onPressed: _onOfferPressed);
              }),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
          child: PageIndicator(length: _offerList.length, selected: _indicator),
        )
      ],
    );
  }
}
