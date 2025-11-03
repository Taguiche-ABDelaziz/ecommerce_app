import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/core/constant/color.dart';
import 'package:ecommerce/linkapi.dart';

class CustomItmesCartListe extends StatelessWidget {
  //final ItemsModel itemsModel;
  final String name;
  final String prise;
  final String count;
  final String imagename;
  final void Function()? onAdd;
  final void Function()? onRemove;
  const CustomItmesCartListe({
    Key? key,
    required this.name,
    required this.prise,
    required this.count,
    required this.imagename,
    required this.onAdd,
    required this.onRemove,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: CachedNetworkImage(
                imageUrl: "${AppLink.imagesItems}/$imagename",
                height: 80,
                // fit: BoxFit.cover,
              ),
            ),
            Expanded(
              flex: 3,
              child: ListTile(
                title: Text(name, style: TextStyle(fontSize: 17)),
                subtitle: Text(
                  prise,
                  style: TextStyle(color: AppColor.primaryColor, fontSize: 17),
                ),
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  Container(
                    height: 40,
                    child: IconButton(onPressed: onAdd, icon: Icon(Icons.add)),
                  ),
                  Container(
                    height: 20,
                    child: Text(count, style: TextStyle(fontFamily: "sans")),
                  ),
                  Container(
                    height: 30,
                    child: IconButton(
                      onPressed: onRemove,
                      icon: Icon(Icons.remove),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
