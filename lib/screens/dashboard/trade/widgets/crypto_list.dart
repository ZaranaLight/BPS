import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/dashboard/trade/model/trade_coin_model.dart';
import 'package:bps_mobile/screens/dashboard/trade/widgets/crypto_item.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';

class CryptoList extends StatelessWidget {
  const CryptoList({
    super.key,
    this.coinModel,
    this.atLastIndexReached,
  });

  final TradeCoinModel? coinModel;
  final VoidCallback? atLastIndexReached;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        if (index >= (coinModel?.data ?? []).length) {
          if ((coinModel?.totalPages ?? 0) <=
              (int.tryParse(coinModel?.page ?? "") ?? 0)) {
            return const SizedBox();
          }
          atLastIndexReached?.call();
          return SizedBox(
            height: 100.hh,
            child: const SmallLoader(),
          );
        }
        return CryptoItem(
          coinData: coinModel?.data?[index],
          fromSearch: false,
        );
      },
      separatorBuilder: (context, index) {
        return const Divider(
          color: ColorRes.grey9,
          thickness: 1,
          height: 0,
        );
      },
      itemCount: (coinModel?.data?.length ?? 0) + 1,
    );
  }
}
