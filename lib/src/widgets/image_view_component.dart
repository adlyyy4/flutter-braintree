import 'dart:io';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

// This image component will fade in image when loaded successfully

class ImageViewComponent extends Image {
  static Widget _imageAnimationWidget({
    required Widget image,
    required bool enableAnimation,
    required bool enableTransparency,
  }) {
    if (enableAnimation) {
      return AnimatedOpacity(
        curve: Curves.easeOut,
        opacity: enableTransparency ? 0 : 1,
        duration: const Duration(seconds: 1),
        child: image,
      );
    } else {
      return image;
    }
  }

  static Widget _errorPlaceHolderWidget(Widget? errorPlaceholder) {
    return errorPlaceholder ?? const SizedBox();
  }

  ImageViewComponent.file({
    Key? key,
    required File file,
    Widget? errorPlaceholder,
    double? width,
    double? height,
    BoxFit? fit = BoxFit.cover,
  }) : super.file(
         file,
         key: key,
         fit: fit,
         width: width,

         height: height,
         frameBuilder: (context, image, frame, wasSynchronouslyLoaded) {
           return _imageAnimationWidget(
             image: image,
             enableAnimation: !wasSynchronouslyLoaded,
             enableTransparency: frame == null,
           );
         },
         errorBuilder: (_, _, _) {
           return _errorPlaceHolderWidget(errorPlaceholder);
         },
       );

  ImageViewComponent.asset({
    Key? key,
    required String path,
    Widget? errorPlaceholder,
    double? width,
    double? height,
    Color? color,
    String? packageName,
    BoxFit? fit = BoxFit.cover,
  }) : super.asset(
         path,
         package: packageName,
         key: key,
         fit: fit,
         width: width,
         height: height,
         color: color,
         frameBuilder: (context, image, frame, wasSynchronouslyLoaded) {
           return _imageAnimationWidget(
             image: image,
             enableAnimation: !wasSynchronouslyLoaded,
             enableTransparency: frame == null,
           );
         },
         errorBuilder: (_, _, _) {
           return _errorPlaceHolderWidget(errorPlaceholder);
         },
       );

  ImageViewComponent.memory({
    Key? key,
    required Uint8List data,
    Widget? errorPlaceholder,
    double? width,
    double? height,
    BoxFit? fit = BoxFit.cover,
  }) : super.memory(
         data,
         key: key,
         fit: fit,
         width: width,
         height: height,
         frameBuilder: (context, image, frame, wasSynchronouslyLoaded) {
           return _imageAnimationWidget(
             image: image,
             enableAnimation: !wasSynchronouslyLoaded,
             enableTransparency: frame == null,
           );
         },
         errorBuilder: (_, _, _) {
           return _errorPlaceHolderWidget(errorPlaceholder);
         },
       );

  ImageViewComponent.network({
    Key? key,
    required String url,
    Widget? errorPlaceholder,
    double? width,
    double? height,
    BoxFit? fit = BoxFit.cover,
  }) : super.network(
         url,
         key: key,
         fit: fit,
         width: width,
         height: height,
         frameBuilder: (context, image, frame, wasSynchronouslyLoaded) {
           return _imageAnimationWidget(
             image: image,
             enableAnimation: !wasSynchronouslyLoaded,
             enableTransparency: frame == null,
           );
         },
         errorBuilder: (_, _, _) {
           return _errorPlaceHolderWidget(errorPlaceholder);
         },
       );
}
