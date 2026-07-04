import 'package:flutter/material.dart';

class Category extends StatelessWidget {
  final Image image;
  final String title;
  final Color containerColor;
  const Category({
    super.key,
    required this.image,
    required this.containerColor,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 70,
          width: 70,
          decoration: BoxDecoration(
            color: containerColor,
            borderRadius: BorderRadius.circular(15),
          ),
          child: image,
        ),
        SizedBox(height: 10),
        Text(title, style: TextStyle(color: Colors.grey, fontSize: 16)),
      ],
    );
  }
}
