import 'package:bps_mobile/common/loader.dart';
import 'package:flutter/material.dart';

class CustomListView extends StatelessWidget {
  const CustomListView({
    super.key,
    this.padding,
    this.itemCount,
    required this.itemBuilder,
    this.separatorBuilder,
    this.physics,
    this.emptyWidget,
    this.primary,
    this.showEmptyWidget = false,
    this.onRefresh,
    this.shrinkWrap,
    this.keyboardDismissBehavior = ScrollViewKeyboardDismissBehavior.manual,
    this.controller,
  });

  final EdgeInsetsGeometry? padding;
  final int? itemCount;
  final Widget? Function(BuildContext, int) itemBuilder;
  final Widget Function(BuildContext, int)? separatorBuilder;
  final ScrollPhysics? physics;
  final Widget? emptyWidget;
  final bool showEmptyWidget;
  final bool? primary;
  final bool? shrinkWrap;
  final Future<void> Function()? onRefresh;
  final ScrollViewKeyboardDismissBehavior keyboardDismissBehavior;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    return AppRefreshIndicator(
      onRefresh: onRefresh,
      child: Stack(
        alignment: Alignment.center,
        children: [
          ListView.separated(
            controller: controller,
            itemCount: itemCount ?? 0,
            padding: padding,
            primary: primary,
            shrinkWrap: shrinkWrap ?? false,
            physics: physics ?? const AlwaysScrollableScrollPhysics(),
            itemBuilder: itemBuilder,
            keyboardDismissBehavior: keyboardDismissBehavior,
            separatorBuilder: separatorBuilder ?? ((con, index) => const SizedBox()),
          ),
          if (showEmptyWidget) emptyWidget ?? const SizedBox(),
        ],
      ),
    );
  }
}
