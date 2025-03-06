import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';

class CommonAppButton extends StatelessWidget {
  final Function()? onTap;
  final String? title;
  final double? height;
  final double? width;
  final Color bgColor;
  final Color textColor;
  final TextStyle? style;
  final EdgeInsetsGeometry? padding;
  final Widget? icon;
  final bool enabled;

  const CommonAppButton({
    super.key,
    this.title,
    this.onTap,
    this.height,
    this.width,
    this.bgColor = ColorRes.buttonColor,
    this.textColor = ColorRes.white,
    this.style,
    this.padding,
    this.icon,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 100.w,
      height: height,
      decoration: BoxDecoration(
        color: enabled == true ? bgColor : bgColor.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(50),
          child: Padding(
            padding: padding ?? EdgeInsets.symmetric(vertical: 20.hh),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) icon!,
                Text(
                  title ?? "",
                  style: style ?? styleW500S16.copyWith(color: textColor),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class OutlineAppButton extends StatelessWidget {
  final Function()? onTap;
  final String? title;
  final double? height;
  final double? width;
  final Color textColor;
  final TextStyle? style;
  final EdgeInsetsGeometry? padding;
  final Widget? icon;
  final bool? enabled;

  const OutlineAppButton({
    super.key,
    this.title,
    this.onTap,
    this.height,
    this.width,
    this.textColor = ColorRes.grey19,
    this.style,
    this.padding,
    this.icon,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 100.w,
      height: height,
      decoration: BoxDecoration(
          color: enabled == true ? null : ColorRes.grey7.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(50),
          border: Border.all(
            color: textColor,
            width: 1.3,
          )),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(50),
          child: Padding(
            padding: padding ?? EdgeInsets.symmetric(vertical: 20.hh),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon != null) icon!,
                Text(
                  title ?? "",
                  style: style ?? styleW500S14.copyWith(color: textColor),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
