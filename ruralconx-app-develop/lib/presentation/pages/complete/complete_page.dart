import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:ruralconx/presentation/bloc/user/user_bloc.dart';
import 'package:ruralconx/presentation/widgets/dialogs/selector_dialog.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/image_selector.dart';
import 'package:ruralconx/utils/log.dart';
import 'package:ruralconx/utils/mock.dart';
import 'package:ruralconx/utils/session.dart';
import 'package:ruralconx/utils/styles.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class CompletePage extends StatefulWidget {

  const CompletePage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _CompletePageState();
}

class _CompletePageState extends State<CompletePage> {

  late BuildContext _blocContext;
  bool _isLoading = false;

  String? _gender = Session.profile.gender;
  String? _sector = Session.profile.sector;
  String _locations = "";

  void _onBackPressed() {
    Navigator.pop(context);
  }

  void _onImagePressed() {
    ImageSelector.showSelector(context, const CropAspectRatio(ratioX: 1, ratioY: 1), onComplete: (imagePath) {
      if (imagePath != null) {

      }
    });
  }

  void _onGenderPressed() {
    SelectorDialog(context, "Gender", _gender, Mock.getGender(), 220, onComplete: (newValue) {
      setState(() {
        _gender = newValue;
      });
    }).show();
  }

  void _onSectorPressed() {
    SelectorDialog(context, "Sector laboral", _sector, Mock.getSector(), 400, onComplete: (newValue) {
      setState(() {
        _sector = newValue;
      });
    }).show();
  }

  void _onLocationPressed() {
    SelectorDialog(context, "Ubicación", _locations, Mock.getLocations(), 400, onComplete: (newValue) {
      setState(() {
        _locations = newValue;
      });
    }).show();
  }

  void _onSavePressed() {
    _onBackPressed();
    HashMap<String, String?> changes = HashMap<String, String?>();
    if (_gender != Session.profile.gender) {
      changes.addAll({"gender": _gender});
    }
    if (_sector != Session.profile.sector) {
      changes.addAll({"sector": _sector});
    }
    _blocContext.read<UserBloc>().add(UpdateUser(changes: changes));
  }

/// ----------------------------------------------------------------------------
/// LISTENER
/// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UserBloc()..add(const InitUserBloc()),
      child: BlocListener<UserBloc, UserState>(
        listener: (context, state) {
          Log.state(context, state);
          _blocContext = context;

          /// Update User
          if (state is UpdateUserLoading) {
            setState(() {
              _isLoading = true;
            });
          } else if (state is UpdateUserFailure) {
            setState(() {
              _isLoading = false;
            });
          } else if (state is UpdateUserSuccess) {
            setState(() {
              _isLoading = false;
            });
          }
        },
        child: BlocBuilder<UserBloc, UserState>(
          builder: (context, state) {
            return _screen();
          },
        )
      ),
    );
  }

/// ----------------------------------------------------------------------------
/// VIEW
/// ----------------------------------------------------------------------------

  Widget _screen() {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SingleChildScrollView(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              _titleView(),
              const SizedBox(height: 10),
              _form(),
              SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20.0),
        child: RoundedButton(
          text: "Guardar",
          color: AppColors.blue,
          onPressed: _onSavePressed,
        ),
      ),
    );
  }


  Widget _titleView() {
    return Container(
      padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
      decoration: const BoxDecoration(
        color: AppColors.blue,
        borderRadius: BorderRadius.only(bottomRight: Radius.circular(20), bottomLeft: Radius.circular(20)),
        boxShadow: [
          BoxShadow(color: AppColors.shadow, spreadRadius: 0, blurRadius: 5),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: _onBackPressed,
            child: const Padding(
              padding: EdgeInsets.all(20),
              child: Icon(AppIcons.back, color: AppColors.white),
            ),
          ),
          Text("Completar perfil", style: Styles.defaultLarge(AppColors.white)),
          const Padding(
            padding: EdgeInsets.all(20),
            child: Icon(AppIcons.back, color: AppColors.transparent),
          ),
        ],
      ),
    );
  }

  Widget _form() {
    return Column(
      children: [
        Visibility(
          visible: Session.profile.image!.isEmpty,
          child: _image(),
        ),
        Visibility(
          visible: Session.profile.gender!.isEmpty,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: _selector("Género", AppIcons.circumference, _gender!, _onGenderPressed),
          ),
        ),
        Visibility(
          visible: Session.profile.sector!.isEmpty,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: _selector("Sector laboral", AppIcons.work, _sector!, _onSectorPressed),
          ),
        ),
        Visibility(
          visible: Session.profile.location!.isEmpty,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: _selector("Ubicación", AppIcons.location, _locations, _onLocationPressed),
          ),
        ),
      ],
    );
  }

  Widget _image() {
    return SizedBox(
        height: MediaQuery.of(context).size.width - 40,
        width: MediaQuery.of(context).size.width - 40,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: GestureDetector(
              child: Container(color: AppColors.graySuperLight, child: const Icon(AppIcons.gallery_add, size: 40, color: AppColors.gray)),
              onTap: _onImagePressed),
        ));
  }

  Widget _selector(String title, IconData icon, String value, Function onPressed) {
    return GestureDetector(
      onTap: onPressed as void Function()?,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
              color: AppColors.gray
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Icon(icon, color: AppColors.gray),
                  ),
                  if (value.isEmpty)
                    Text(title, style: const TextStyle(fontSize: Dimen.TEXT_NORMAL, color: AppColors.gray)),
                  if (value.isNotEmpty)
                    Text(value, style: const TextStyle(fontSize: Dimen.TEXT_NORMAL, color: AppColors.grayDark)),
                ],
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Icon(AppIcons.arrow_down, color: AppColors.gray),
              ),
            ],
          ),
        ),
      ),
    );
  }

}
