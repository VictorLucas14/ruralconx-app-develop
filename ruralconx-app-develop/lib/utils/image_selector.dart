import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/constants.dart';
import 'package:ruralconx/utils/icons.dart';

class ImageSelector {

  static void showSelector(BuildContext context, CropAspectRatio ratio, {Function? onComplete}) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext buildContext) {
          return
            SafeArea(
              child: Wrap(
                children: <Widget>[
                  ListTile(
                      leading: const Icon(AppIcons.gallery),
                      title: const Text("Galería"),
                      onTap: () {
                        getFrom(ImageSource.gallery, ratio).then((imagePath) => onComplete!(imagePath));
                        Navigator.of(context).pop();
                      }),
                  ListTile(
                    leading: const Icon(AppIcons.camera),
                    title: const Text("Camara"),
                    onTap: () {
                      getFrom(ImageSource.camera, ratio).then((imagePath) => onComplete!(imagePath));
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
              //  ),
            );
        });
    return;
  }

  static Future<String> getFrom(ImageSource source, CropAspectRatio ratio) async {
    XFile? image = await ImagePicker().pickImage(source: source);
    if (image != null) {
      var cropped = (await ImageCropper().cropImage(
          sourcePath: image.path,
          aspectRatio: ratio,
          compressQuality: Constants.compressionQuality,
          maxWidth: Constants.imageMaxWidth,
          maxHeight: Constants.imageMaxHeight,
          compressFormat: ImageCompressFormat.jpg,
          uiSettings: [
            AndroidUiSettings(
              toolbarColor: AppColors.black,
              toolbarWidgetColor: AppColors.white,
              toolbarTitle: "Recortar imagen",
              hideBottomControls: true,
              showCropGrid: false,
            ),
            IOSUiSettings(
              title: "Recortar imagen",
              showCancelConfirmationDialog: true,
            )
          ]));

      return cropped!.path;
    }
    return "";
  }

}
