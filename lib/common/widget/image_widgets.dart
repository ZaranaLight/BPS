import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CachedImage extends StatelessWidget {
  final String? url;
  final double boarderRadius;
  final double height;
  final double width;
  final BoxFit fit;
  final Widget? errorWidget;

  const CachedImage(
    this.url, {
    super.key,
    this.boarderRadius = 0,
    this.height = 20,
    this.width = 20,
    this.fit = BoxFit.cover,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    if (url == null) {
      return _errorWidget();
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(boarderRadius),
      child: CachedNetworkImage(
        imageUrl: url.toString(),
        height: height,
        width: width,
        fit: fit,
        errorWidget: (con,str,obj){
          return _errorWidget();
        },
        progressIndicatorBuilder: (con,str,progress){
          return Center(
            child: CircularProgressIndicator(
              value: progress.progress,
            ),
          );
        },
      ),
    );
  }

  Widget _errorWidget() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(boarderRadius),
      child: errorWidget ??
          SizedBox(
            height: height,
            width: width,
            child: const Center(
              child: Icon(Icons.error),
            ),
          ),
    );
  }
}

class NetworkImages extends StatelessWidget {
  final String? url;
  final double boarderRadius;
  final double? height;
  final double? width;
  final BoxFit fit;
  final Widget? errorWidget;

  const NetworkImages(
    this.url, {
    super.key,
    this.boarderRadius = 0,
    this.height,
    this.width,
    this.fit = BoxFit.cover,
    this.errorWidget,
  });

  @override
  Widget build(BuildContext context) {
    if (url == null) {
      return _errorWidget();
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(boarderRadius),
      child: Image.network(
        url.toString(),
        height: height,
        width: width,
        fit: fit,
        errorBuilder: (con,str,obj){
          return _errorWidget();
        },
        loadingBuilder: (con,child,progress){
          if(progress?.cumulativeBytesLoaded == progress?.expectedTotalBytes){
            return child;
          }
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }

  Widget _errorWidget() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(boarderRadius),
      child: errorWidget ??
          SizedBox(
            height: height,
            width: width,
            child: const Center(
              child: Icon(Icons.error),
            ),
          ),
    );
  }
}
