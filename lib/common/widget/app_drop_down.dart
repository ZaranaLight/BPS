import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';

class AppDropDown<T> extends StatelessWidget {
  final T? value;
  final List<T> items;
  final Function(T?)? onChanged;
  final String Function(dynamic)? itemAsString;
  final String header;
  final String hintText;
  final String errorText;

  const AppDropDown({
    super.key,
    this.value,
    this.items = const [],
    this.onChanged,
    this.itemAsString,
    this.header = "",
    this.hintText = "",
    this.errorText = "",
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Visibility(
          visible: header.isNotEmpty,
          child: Padding(
            padding: EdgeInsets.only(bottom: 8.hh),
            child: Text(header, style: styleW500S16),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: ColorRes.lightBlue,
          ),
          child: ButtonTheme(
            alignedDropdown: true,
            padding: EdgeInsets.zero,
            child: DropdownButton<T>(
              value: value,
              items: items.map<DropdownMenuItem<T>>((e) {
                return DropdownMenuItem(
                  value: e,
                  child: Text(
                    itemAsString != null ? itemAsString!(e) : e.toString(),
                    style: styleW500S17.copyWith(
                      height: 0,
                    ),
                  ),
                );
              }).toList(),
              dropdownColor: ColorRes.white,
              onChanged: onChanged,
              borderRadius: BorderRadius.circular(10),
              underline: const SizedBox(),
              isDense: true,
              isExpanded: true,
              style: styleW500S17.copyWith(height: 0),
              hint: Text(
                hintText,
                style: styleW400S16.copyWith(
                  color: ColorRes.grey,
                ),
              ),
              icon: SvgAsset(
                imagePath: AssetRes.arrowDownIcon,
                height: 19.65.ww,
              ),
              padding: EdgeInsets.only(
                top: 16.ww,
                bottom: 16.ww,
                right: 16.ww,
              ),
            ),
          ),
        ),
        ErrorText(
          text: errorText,
          topPadding: true,
        ),
      ],
    );
  }
}
