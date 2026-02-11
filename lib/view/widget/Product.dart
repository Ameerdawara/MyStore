import 'package:flutter/material.dart';
import 'package:mystore/constans/Color.dart';
import 'package:mystore/view/widget/MyLoading.dart';

class Product extends StatelessWidget {
  final String imageUrl;
  final String name;
  final int price;

  const Product({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 0.5), // الحد الأسود الرفيع
        borderRadius: BorderRadius.circular(12),
      ),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: EdgeInsets.zero, // حتى لا يتكرر الهامش مع Container
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // صورة المنتج
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.fitWidth,
                  height: 200,
                  width: 200,
                ),
              ),
            ),

            // اسم المنتج والسعر
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$price SP',
                    style:  TextStyle(color: MyColors.primary),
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
