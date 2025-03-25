import 'package:flutter/material.dart';

class AppLoader extends StatelessWidget {
  const AppLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return const CircularProgressIndicator();
    // return Lottie.asset(AssetRes.appLoader, width: 200.ww,);
  }
}

class SmallLoader extends StatelessWidget {
  const SmallLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: AppLoader());
  }
}

class StackedLoader extends StatelessWidget {
  final Widget? child;
  final bool? loading;

  const StackedLoader({super.key, this.child, this.loading});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child ?? const SizedBox(),
        if (loading == true)
          const Center(
            child: CircularProgressIndicator(),
            // child: AppLoader(),
          )
        else
          const SizedBox(),
      ],
    );
  }
}

class AppRefreshIndicator extends StatelessWidget {
  final Widget child;
  final Future<void> Function()? onRefresh;

  const AppRefreshIndicator({
    super.key,
    required this.child,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    if (onRefresh == null) return child;
    return RefreshIndicator(
      onRefresh: onRefresh!,
      strokeWidth: 4,
      child: child,
    );
  }
}