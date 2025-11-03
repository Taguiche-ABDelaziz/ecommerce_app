import 'package:ecommerce/controller/productdetails_controller.dart';
import 'package:ecommerce/core/class/handlingdataview.dart';
import 'package:ecommerce/core/constant/color.dart';
import 'package:ecommerce/core/constant/routes.dart';
import 'package:ecommerce/view/widget/productdetails/priceandcount.dart';
import 'package:ecommerce/view/widget/productdetails/subitemslist.dart';
import 'package:ecommerce/view/widget/productdetails/toppageproductdetails.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    ProductDetailsControllerImp controller = Get.put(
      ProductDetailsControllerImp(),
    );
    return Scaffold(
      bottomNavigationBar: Container(
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        height: 50,

        child: MaterialButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          color: AppColor.secondColor,
          onPressed: () {
            Get.toNamed(AppRoute.cart);
          },
          child: Text(
            "74".tr,
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: GetBuilder<ProductDetailsControllerImp>(
        builder: (controller) => HandlingDataView(
          statusRequest: controller.statusRequest,
          widget: ListView(
            children: [
              Toppageproductdetails(),
              SizedBox(height: 100),
              Container(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${controller.itemsModel.itemsName}",
                      style: Theme.of(
                        context,
                      ).textTheme.displayLarge!.copyWith(color: AppColor.black),
                    ),
                    SizedBox(height: 10),
                    PriceAndCountItems(
                      onAdd: () {
                        controller.add();
                      },
                      onRemove: () {
                        controller.remove();
                      },
                      price: "${controller.itemsModel.itemsPrice}",
                      count: "${controller.countitems}",
                    ),
                    SizedBox(height: 10),
                    Text(
                      "${controller.itemsModel.itemsDesc}",
                      style: Theme.of(context).textTheme.headlineSmall!,
                    ),
                    SizedBox(height: 10),
                    Text(
                      "58".tr,
                      style: Theme.of(
                        context,
                      ).textTheme.displayLarge!.copyWith(color: AppColor.black),
                    ),
                    SizedBox(height: 10),
                    SubItemsList(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
