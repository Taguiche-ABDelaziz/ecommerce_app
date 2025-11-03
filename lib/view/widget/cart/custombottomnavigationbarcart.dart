import 'package:ecommerce/core/constant/color.dart';
import 'package:ecommerce/view/widget/cart/buttomcart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomBottomNavigationBarCart extends StatelessWidget {
  final String price;
  final String shipping;
  final String totalprice;

  const CustomBottomNavigationBarCart({
    super.key,
    required this.price,
    required this.shipping,
    required this.totalprice,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text("69".tr, style: TextStyle(fontSize: 18)),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text("$price", style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text("70".tr, style: TextStyle(fontSize: 18)),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text("$shipping ", style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
          Divider(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "71".tr,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  totalprice,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColor.primaryColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          CustomButtomCart(textbutton: "Place Order", onPressed: () {}),
        ],
      ),
    );
  }
}
