import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mystore/constans/Color.dart';
import 'package:mystore/view/widget/MyButton.dart';
import 'package:mystore/view/widget/NewTextField.dart';
import '../../controller/AddController.dart';

class AddProduct extends StatelessWidget {
  AddProduct({super.key});

  AddController controller = Get.put(AddController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: MyColors.primary,
          title: Text('Add product'),
          centerTitle: true,
        ),
        body: ListView(
          padding: EdgeInsets.all(10),
          children: [
            SizedBox(
              height: 10,
            ),
            MyNewTextForm(
                label: 'Product Name',
                hint: 'Enter the product name',
                mycontroller: controller.productName,
                icon: Icon(Icons.chrome_reader_mode)),
            SizedBox(
              height: 10,
            ),
            MyNewTextForm(
                label: 'Product description',
                hint: 'Enter the description',
                mycontroller: controller.des,
                icon: Icon(Icons.description)),
            SizedBox(
              height: 10,
            ),
            MyNewTextForm(
                label: 'Product price',
                hint: 'Enter the product price',
                mycontroller: controller.price,
                icon: Icon(Icons.price_change)),
            SizedBox(
              height: 20,
            ),
            const Text(
              "     Add a picture :",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30,),
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,children: [
              IconButton(onPressed: (){controller.getimageGallery();}, icon: Icon(Icons.image,size: 40,color: MyColors.primary,)),
              IconButton(onPressed: (){controller.getimageCamera();}, icon: Icon(Icons.camera_alt,size: 40,color: MyColors.primary,))

            ],),
            SizedBox(height: 50,),
            MyButton(text: 'Add', onPressed: ()async{
              if(controller.url==null){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Add an image !')));
              }
              else await controller.addProductToStore();
            })
          ],
        ));
  }
}
