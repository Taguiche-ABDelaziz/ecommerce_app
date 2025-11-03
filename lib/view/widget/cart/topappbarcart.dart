import 'package:flutter/material.dart';

class TopAppBarCart extends StatelessWidget {
  final String title;
  final void Function()? onPressedback;
  const TopAppBarCart({
    Key? key,
    required this.title,
    required this.onPressedback,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Row(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.centerLeft,
              child: IconButton(onPressed: onPressedback, icon: Icon(Icons.arrow_back)),
            ),
          ),
          Expanded(
            child: Container(
              alignment: Alignment.center,
              child: Text(
                title,
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          Spacer(),
        ],
      ),
    );
  }
}
