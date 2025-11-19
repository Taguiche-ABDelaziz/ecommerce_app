import 'package:ecommerce/controller/address/add_controller.dart';
import 'package:ecommerce/controller/address/adddetails_controller.dart';
import 'package:ecommerce/core/class/handlingdataview.dart';
import 'package:ecommerce/core/shared/coustombuttom.dart';
import 'package:ecommerce/view/widget/auth/customtextformauth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddressAdddetails extends StatelessWidget {
  const AddressAdddetails({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AddAdressController());
    return Scaffold(
      appBar: AppBar(title: Text("80".tr)),
      body: Container(
        padding: EdgeInsets.all(10),
        child: GetBuilder<AddressAdddetailsController>(
          builder: (controller) => HandlingDataView(
            statusRequest: controller.statusRequest,
            widget: ListView(
              children: [
                CustomTextFormAuth(
                  hintText: "82".tr,
                  labeltext: "82".tr,
                  iconData: Icons.location_city,
                  mycontroller: controller.cite,
                  valid: (val) {},
                  isNumbe: false,
                  obscureText: false,
                ),
                CustomTextFormAuth(
                  hintText: "83".tr,
                  labeltext: "83".tr,
                  iconData: Icons.streetview,
                  mycontroller: controller.street,
                  valid: (val) {},
                  isNumbe: false,
                  obscureText: false,
                ),
                CustomTextFormAuth(
                  hintText: "84".tr,
                  labeltext: "84".tr,
                  iconData: Icons.location_city,
                  mycontroller: controller.name,
                  valid: (val) {},
                  isNumbe: false,
                  obscureText: false,
                ),
                CustomButtom(
                  text: "81".tr,
                  onPressed: () {
                    controller.addAddress();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
