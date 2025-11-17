import 'package:ecommerce/controller/myfavorite_controller.dart';
import 'package:ecommerce/view/widget/myfavorite/customlistefavoriteitems.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomItems extends StatelessWidget {
  const CustomItems({super.key});

  @override
  Widget build(BuildContext context) {
    MyfavoritecontrollerImp controller = Get.put(MyfavoritecontrollerImp());
    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: controller.data.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.7,
      ),
      itemBuilder: (context, index) {
        return CustomListFavoirteItems(myFavoriteModel: controller.data[index]);
      },
    );
  }
}
