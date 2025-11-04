import 'package:ecommerce/controller/cart_controller.dart';
import 'package:ecommerce/core/class/handlingdataview.dart';
import 'package:ecommerce/view/widget/cart/custombottomnavigationbarcart.dart';
import 'package:ecommerce/view/widget/cart/customitmescartliste.dart';
import 'package:ecommerce/view/widget/cart/topappbarcart.dart';
import 'package:ecommerce/view/widget/cart/topcardcart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Cart extends StatelessWidget {
  const Cart({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CartController());
    return Scaffold(
      bottomNavigationBar: GetBuilder<CartController>(
        builder: (controller) => CustomBottomNavigationBarCart(
          price: "${controller.priceorders}",
          shipping: "300.00\$",
          totalprice: "1500.00\$",
        ),
      ),
      body: GetBuilder<CartController>(
        builder: ((controller) => HandlingDataView(
          statusRequest: controller.statusRequest,
          widget: ListView(
            children: [
              TopAppBarCart(title: "67".tr, onPressedback: Get.back),
              SizedBox(height: 10),
              TopCardCart(
                title:
                    "You Have ${controller.totalcountitems} Items in Your liste"
                        .tr,
              ),
              Container(
                padding: EdgeInsets.all(10),
                child: Column(
                  children: [
                    ...List.generate(
                      controller.data.length,
                      (index) => CustomItmesCartListe(
                        onAdd: () async {
                          await controller.add(controller.data[index].itemsId!);
                          controller.refreshPage();
                        },
                        onRemove: () async {
                          await controller.delete(
                            controller.data[index].itemsId!,
                          );
                          controller.refreshPage();
                        },
                        imagename: "${controller.data[index].itemsImage}",
                        name: "${controller.data[index].itemsName}",
                        prise: "${controller.data[index].itemsPrice}\$",
                        count: "${controller.data[index].countitems}",
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        )),
      ),
    );
  }
}
