import 'package:bps_mobile/common/extansions.dart';
import 'package:bps_mobile/common/loader.dart';
import 'package:bps_mobile/common/styles.dart';
import 'package:bps_mobile/common/widget/common_widget.dart';
import 'package:bps_mobile/common/widget/custom_scrolls.dart';
import 'package:bps_mobile/common/widget/sizer.dart';
import 'package:bps_mobile/screens/kids/add_new_kid/add_new_kid.dart';
import 'package:bps_mobile/screens/kids/kids_access/kid_access_controller.dart';
import 'package:bps_mobile/utils/asset_res.dart';
import 'package:bps_mobile/utils/color_res.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../generate_smart_card/generate_smart_card_screen.dart';

class PendingKidsList extends StatelessWidget {
  const PendingKidsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GetBuilder<KidsAccessController>(
        id: "kids",
        builder: (controller) {
          return CustomListView(
            itemCount: (controller.kidsModel?.data?.length ?? 0) + 1,
            showEmptyWidget: ((controller.kidsModel?.data?.isEmpty) ?? true) &&
                !controller.loader,
            emptyWidget: Image.asset(
              AssetRes.girlReadingBook,
            ),
            onRefresh: () => controller.getKidsList(resetData: true),
            separatorBuilder: (context, index) {
              return SizedBox(height: 10.hh);
            },
            itemBuilder: (con, index) {
              if (index >= (controller.kidsModel?.data ?? []).length) {
                if ((controller.kidsModel?.totalPages ?? 0) <=
                    (controller.kidsModel?.page ?? 0)) {
                  return const SizedBox();
                }
                if (!controller.kidsApiCalling) {
                  controller.getKidsList();
                }
                return SizedBox(
                  height: 100.hh,
                  child: const SmallLoader(),
                );
              }
              final model = controller.kidsModel?.data?[index];
              return InkWell(
                onTap: () {
                  Get.to(() => const GenerateSmartCardScreen());
                },
                child: Container(
                  padding: EdgeInsets.all(15.hh),
                  decoration: BoxDecoration(
                    color: ColorRes.buttonColor,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (controller.currentTab != 0)
                            InkWell(
                              onTap: () {
                                Get.to(
                                  () => const AddNewKidScreen(),
                                  arguments: {
                                    "isUpdate": true,
                                    "id": model?.id ?? "",
                                    "fname": model?.firstName ?? "",
                                    "lname": model?.lastName ?? "",
                                    "email": model?.email ?? "",
                                    "dob": model?.dob ?? "",
                                  },
                                );
                              },
                              child: const Padding(
                                padding: EdgeInsets.only(top: 6),
                                child: SvgAsset(
                                  imagePath: AssetRes.editIcon,
                                  color: ColorRes.white2,
                                ),
                              ),
                            ),
                          10.ww.spaceHorizontal,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${model?.firstName ?? ""} ${model?.lastName ?? ""}",
                                style: styleW600S16.copyWith(
                                  color: ColorRes.white,
                                ),
                              ),
                              Text(
                                "Active since ${model?.createdAt?.toDdMmmYyyy ?? ""}",
                                style: styleW400S12.copyWith(
                                  color: ColorRes.white,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                      14.hh.spaceVertical,
                      Container(
                        width: MediaQuery.of(context).size.width,
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        decoration: BoxDecoration(
                          color: ColorRes.white,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: ColorRes.grey18),
                        ),
                        child: Text(
                          "view".tr,
                          style: styleW400S12,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
