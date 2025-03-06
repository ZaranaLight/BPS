import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgAsset extends StatelessWidget {
  final String imagePath;
  final double? height;
  final double? width;
  final Color? color;
  final BoxFit? boxFit;

  const SvgAsset({
    super.key,
    required this.imagePath,
    this.height,
    this.width,
    this.color,
    this.boxFit,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      imagePath,
      height: height,
      width: width,
      fit: boxFit ?? BoxFit.contain,
      colorFilter: color == null
          ? null
          : ColorFilter.mode(
              color!,
              BlendMode.srcIn,
            ),
    );
  }
}

class SvgNetwork extends StatelessWidget {
  final String? url;
  final double? height;
  final double? width;
  final Color? color;
  final BoxFit? boxFit;
  final double boarderRadius;
  final Widget? errorWidget;

  const SvgNetwork({
    super.key,
    required this.url,
    this.height,
    this.width,
    this.color,
    this.boxFit,
    this.errorWidget,
    this.boarderRadius = 0,
  });

  @override
  Widget build(BuildContext context) {
    if (url == null) {
      return _errorWidget();
    }
    return SvgPicture.network(
      url!,
      height: height,
      width: width,
      fit: boxFit ?? BoxFit.contain,
      colorFilter: color == null
          ? null
          : ColorFilter.mode(
              color!,
              BlendMode.srcIn,
            ),
      errorBuilder: (con,str,obj){
        return _errorWidget();
      },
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

class ErrorText extends StatelessWidget {
  final String? text;
  final bool topPadding;

  const ErrorText({super.key, this.text, this.topPadding = false});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: (text ?? '').isNotEmpty,
      child: Padding(
        padding: EdgeInsets.only(top: topPadding ? 5 : 0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Error Icon
            SvgAsset(
              imagePath: AssetRes.errorIcon,
              height: 16.ww,
            ),

            /// Space
            SizedBox(width: 4.ww),

            /// Error Text
            Expanded(
              child: Text(
                text ?? '',
                style: styleW500S12.copyWith(
                  color: ColorRes.red,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ErrorTextCenter extends StatelessWidget {
  final String? text;
  final bool topPadding;

  const ErrorTextCenter({super.key, this.text, this.topPadding = false});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: (text ?? '').isNotEmpty,
      child: Padding(
        padding: EdgeInsets.only(top: topPadding ? 5 : 0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// Error Icon
            SvgAsset(
              imagePath: AssetRes.errorIcon,
              height: 16.ww,
            ),

            /// Space
            SizedBox(width: 4.ww),

            /// Error Text
            Text(
              text ?? '',
              style: styleW500S12.copyWith(
                color: ColorRes.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
