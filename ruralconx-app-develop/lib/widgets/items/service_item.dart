import 'package:flutter/material.dart';
import 'package:ruralconx/domain/entities/service.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/styles.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';
import 'package:ruralconx/widgets/image_viewer.dart';

class ServiceItem extends StatelessWidget {

  final Service service;
  final VoidCallback? onPressed;

  const ServiceItem({Key? key, required this.service, this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.all(Radius.circular(20)),
        boxShadow: [
          BoxShadow(color: AppColors.shadow, spreadRadius: 0, blurRadius: 5),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                child: Stack(
                  children: [
                    ImageViewer(
                      path: service.image,
                      width: double.infinity,
                      height: 100,
                    ),
                    Visibility(
                      visible: service.amount! > 0,
                      child: Positioned(
                          top: 10,
                          right: 0,
                          child: RawMaterialButton(
                            onPressed: onPressed,
                            fillColor: Colors.white,
                            child: Text(service.amount.toString(), style: Styles.defaultNormal(AppColors.black)),
                            shape: const CircleBorder(),
                          )),
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
                child: Text(
                  service.title!,
                  textAlign: TextAlign.start,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Styles.defaultLargeBold(AppColors.black),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
                child: Text(
                  service.description!,
                  textAlign: TextAlign.start,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 3,
                  style: Styles.defaultNormal(AppColors.black),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(5),
            child: RoundedButton(
                text: "Añadir",
                color: AppColors.white,
                textColor: AppColors.blue,
                stroke: true,
                onPressed: onPressed,
            ),
          )
        ],
      ),
    );
  }
}
