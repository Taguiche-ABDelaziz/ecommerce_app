import 'package:ecommerce/controller/myfavorite_controller.dart';
import 'package:ecommerce/core/class/handlingdataview.dart';
import 'package:ecommerce/view/widget/myfavorite/customlistefavoriteitems.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Myfavroite extends StatelessWidget {
  const Myfavroite({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(MyfavoritecontrollerImp());
    return Scaffold(
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: GetBuilder<MyfavoritecontrollerImp>(
          builder: (controller) => ListView(
            children: [
              //CustomAppBar(
              //titleappbar: "52".tr,
              //هنا نحيت ايقونة الاشعارات
              // onPressedIcon: () {},
              // onPressedSearch: () {
              //   controller.onSearchItems();
              // },
              // mycontroller: controller.search!,
              // onChanged: (val) {
              //   controller.chackSecarch(val);
              // },
              // onPressedIconFavorite: () {
              //   Get.toNamed(AppRoute.myfavroite);
              // },
              //  ),
              HandlingDataView(
                statusRequest: controller.statusRequest,
                widget: GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: controller.data.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                  ),
                  itemBuilder: (context, index) {
                    return CustomListFavoirteItems(
                      myFavoriteModel: controller.data[index],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
