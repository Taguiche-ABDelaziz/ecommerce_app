import 'package:ecommerce/controller/settings_controller.dart';
import 'package:ecommerce/core/constant/color.dart';
import 'package:ecommerce/core/constant/imageasset.dart';
import 'package:ecommerce/core/constant/routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    SettingsController controller = Get.put(SettingsController());
    return Container(
      child: ListView(
        children: [
          Stack(
            clipBehavior: Clip.none,
            alignment: AlignmentGeometry.center,
            children: [
              Container(height: Get.width / 3, color: AppColor.primaryColor),
              Positioned(
                top: Get.width / 3.9,
                child: Container(
                  padding: EdgeInsets.all(5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor: Colors.grey,
                    backgroundImage: AssetImage(AppImageAsset.avatar),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 100),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: Card(
              child: Column(
                children: [
                  ListTile(
                    onTap: () {},
                    title: Text("62".tr),
                    trailing: Switch(value: true, onChanged: (val) {}),
                  ),
                  Divider(),
                  ListTile(
                    onTap: () {
                      Get.toNamed(AppRoute.addressview);
                    },
                    title: Text("63".tr),
                    trailing: Icon(Icons.location_city_outlined),
                  ),
                  Divider(),
                  ListTile(
                    onTap: () {},
                    title: Text("64".tr),
                    trailing: Icon(Icons.help_outline_rounded),
                  ),
                  Divider(),
                  ListTile(
                    onTap: () {},
                    title: Text("65".tr),
                    trailing: Icon(Icons.phone_callback_outlined),
                  ),
                  Divider(),
                  ListTile(
                    onTap: () {
                      controller.logout();
                    },
                    title: Text("66".tr),
                    trailing: Icon(Icons.exit_to_app),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
