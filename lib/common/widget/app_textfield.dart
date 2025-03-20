import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_utils/get_utils.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController? controller;
  final Function(String)? onChange;
  final Function()? onTap;
  final String? header;
  final String? hintText;
  final String? errorText;
  final TextInputType? textInputType;
  final bool? obscure;
  final bool? isMultiline;
  final TextCapitalization? textCapitalization;
  final Widget? prefix;
  final List<TextInputFormatter>? inputFormatters;
  final int? minLines;
  final bool? readOnly;
  final int? maxLength;

  const AppTextField({
    super.key,
    this.header,
    this.controller,
    this.onChange,
     this.onTap,
    this.hintText,
    this.errorText,
    this.textInputType,
    this.obscure = false,
    this.isMultiline = false,
    this.textCapitalization,
    this.inputFormatters,
    this.prefix,
    this.maxLength,
    this.minLines, this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Header
        Visibility(
          visible: (header ?? '').isNotEmpty,
          child: Padding(
            padding: EdgeInsets.only(bottom: 8.hh),
            child: Text(
              (header ?? '').tr,
              style: styleW500S16,
            ),
          ),
        ),

        /// Text Field
        TextField(
          controller: controller,
          style: styleW500S17,
          keyboardType: textInputType,
          onChanged: onChange,
          onTap: onTap,
          obscureText: obscure ?? false,
          inputFormatters: inputFormatters,
          minLines: minLines,
          readOnly: readOnly ?? false,
          textCapitalization: textCapitalization ?? TextCapitalization.none,
          maxLines: (isMultiline ?? false) ? null : 1,
          maxLength: maxLength,
          textInputAction:
              (isMultiline ?? false) ? TextInputAction.newline : null,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: styleW400S16,
            fillColor: ColorRes.lightBlue,
            filled: true,
            isDense: true,
            prefixIcon: prefix,
            prefixIconConstraints: const BoxConstraints(maxWidth: 50),
            contentPadding:
                EdgeInsets.symmetric(horizontal: 16.ww, vertical: 18.hh),
            border: _border,
            focusedBorder: _border.copyWith(
              borderSide: const BorderSide(color: ColorRes.black2),
            ),
            disabledBorder: _border,
            enabledBorder: _border,
            errorBorder: _border.copyWith(
              borderSide: const BorderSide(color: ColorRes.red),
            ),
            focusedErrorBorder: _border.copyWith(
              borderSide: const BorderSide(color: ColorRes.red),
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

InputBorder _border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: const BorderSide(color: Colors.transparent));
