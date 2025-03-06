import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';

class ProfileDecoratedCard extends StatelessWidget {
  final Widget child;
  const ProfileDecoratedCard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.w,
      decoration: BoxDecoration(
        color: ColorRes.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: ColorRes.black.withValues(alpha:0.15),
              offset: const Offset(0,2),
              blurRadius: 17.5
          )
        ]
      ),
      child: child,
    );
  }
}
