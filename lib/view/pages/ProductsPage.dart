import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mystore/constans/Color.dart';
import 'package:mystore/controller/ProductsController.dart';
import 'package:mystore/view/pages/AddProduct.dart';
import 'package:mystore/view/widget/MyLoading.dart';
import 'package:mystore/view/widget/Product.dart';

class ProductsPage extends StatelessWidget {
  ProductsPage({Key? key}) : super(key: key);
  ProductsController controller = Get.put(ProductsController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GetBuilder<ProductsController>(
        builder: (controller) => controller.loading
            ? MyLoading()
            : GridView.builder(
          padding: EdgeInsets.all(8),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 8, mainAxisSpacing: 8),
          itemCount: controller.products.length,
          itemBuilder: (context, index) {
            final product = controller.products[index];
            return GestureDetector(
              onLongPress: () {
                showDialog(
                    context: context,
                    builder: (_) {
                      TextEditingController priceController =
                      TextEditingController(
                          text: product['price'].toString());
                      return AlertDialog(
                        title: Text('Edit & delete'),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('what you want ?'),
                            SizedBox(height: 10),
                            TextField(
                              controller: priceController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Edit price',
                                border: OutlineInputBorder(),
                              ),
                            ),
                          ],
                        ),
                        actions: [
                          TextButton(
                            onPressed: () async {
                              // تعديل السعر
                              await controller.updateProductPrice(
                                  product['id'],
                                  double.tryParse(
                                      priceController.text) ??
                                      product['price']);
                              Get.back();
                            },
                            child: Text('Edit price'),
                          ),
                          TextButton(
                            onPressed: () async {
                              // حذف المنتج
                              await controller.deleteProduct(product['id'], product['imagePath']);
                              Get.back();
                            },
                            child: Text(
                              'delete product',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                          TextButton(
                            onPressed: () => Get.back(),
                            child: Text('Cancel'),
                          ),
                        ],
                      );
                    });
              },
              child: Product(
                  imageUrl: product['url'],
                  name: product['name'],
                  price: product['price']),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
          label: Text('Add'),
          onPressed: () async {
            await Get.to(() => AddProduct());
            await controller.refreshProducts();
          },
          icon: Icon(
            Icons.add,
            size: 40,
          ),
          backgroundColor: MyColors.primary),
    );
  }
}
