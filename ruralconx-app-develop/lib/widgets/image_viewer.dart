import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:ruralconx/utils/colors.dart';

class ImageViewer extends StatefulWidget {

  final String? path;
  final double? width;
  final double? height;
  final double? radius;
  final BoxFit fit;
  final bool ink;

  const ImageViewer({
    Key? key,
    required this.path,
    this.width,
    this.height,
    this.radius,
    this.fit = BoxFit.cover,
    this.ink = false,
  }) : super(key: key);

  @override
  State<ImageViewer> createState() => _ImageViewerState();
  
}

class _ImageViewerState extends State<ImageViewer> {

  final CacheManager _cacheManager = CacheManager(
    Config(
      'cacheKey',
      stalePeriod: const Duration(days: 7),
      maxNrOfCacheObjects: 100
    )
  );

  @override
  Widget build(BuildContext context) {
    if (widget.radius != null) {
      return SizedBox(
        width: widget.width,
        height: widget.height,
        child: ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(widget.radius!)),
          child: Stack(
            children: [
              Container(color: AppColors.grayLight),
              _image(),
            ],
          ),
        ),
      );
    }
    else {
      return SizedBox(
        width: widget.width,
        height: widget.height,
        child: Center(
          child: Stack(
            children: [
              Container(color: AppColors.grayLight),
              _image(),
            ],
          ),
        ),
      );
    }
  }

  Widget _image() {
    if (widget.path == null) {
      return Container();
    } else if (widget.ink) {
      return Ink.image(
        image: _getInkImage(),
        fit: widget.fit,
      );
    } else if (widget.path!.contains("http")) {
      return _getCachedImage();
    } else if (widget.path!.contains("assets")) {
      return _assetImage();
    } else {
      return _fileImage();
    }
  }

  ImageProvider _getInkImage() {
    return Image(image: CachedNetworkImageProvider(
        widget.path!,
    )).image;
  }

  Widget _getCachedImage() {
    return CachedNetworkImage(
      key: UniqueKey(),
      imageUrl: widget.path!,
      cacheManager: _cacheManager,
      width: widget.width,
      height: widget.height,
      fit: widget.fit,
      //placeholder: (context, url) => CircularProgressIndicator(),
      //errorWidget: (context, url, error) => Icon(Icons.error),
    );
  }

  Widget _assetImage() {
    return Image.asset(
      widget.path!,
      width: widget.width,
      height: widget.height,
      fit: BoxFit.cover,
    );
  }

  Widget _fileImage() {
    return Image.file(
      File(widget.path!),
      width: widget.width,
      height: widget.height,
      fit: BoxFit.cover,
    );
  }

}