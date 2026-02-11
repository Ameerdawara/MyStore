import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:mystore/view/pages/HomePage.dart';
import 'package:mystore/view/pages/LoginPage.dart';
import 'package:mystore/view/widget/AppTextFeild.dart';
import 'package:mystore/view/widget/NumberTextFeild.dart';
import 'package:mystore/view/widget/TimePickerPage.dart';
import '../../constans/Color.dart';
import '../../controller/SignUpController.dart';
import '../widget/MyButton.dart';
import '../widget/TextForm.dart';

class SignUpPTow extends StatelessWidget {
  SignUpPTow({super.key});

  final SignUpController controller = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: Icon(Icons.arrow_back,color: MyColors.primary,), onPressed: () {Get.back();  },),
        backgroundColor: Colors.white,
        elevation: 1,
        title: Row(
          children: [
            const Text(
              "Sign",
              style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
            ),
            Text(
              "Up",
              style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: MyColors.primary),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [
          const SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: AppTextField(
              cities: [
                SelectedListItem(name: 'As-Sweida'),
                SelectedListItem(name: 'Lattakia'),
                SelectedListItem(name: 'Damascus'),
                SelectedListItem(name: 'Tartous'),
                SelectedListItem(name: 'Rural Damascus'),
                SelectedListItem(name: 'Al-Hasakeh'),
                SelectedListItem(name: "Dar'a"),
                SelectedListItem(name: 'Quneitra'),
                SelectedListItem(name: 'Ar-Raqqa'),
                SelectedListItem(name: 'Idleb'),
                SelectedListItem(name: 'Aleppo'),
                SelectedListItem(name: 'Homs'),
                SelectedListItem(name: 'Hama'),
              ],
              textEditingController: controller.city,
              title: "Cities",
              hint: " Tap to select the city",
              isCitySelected: true,
              Option: 'Cities',
            ),
          ),

          const SizedBox(
            height: 10,
          ),
          TimePickerField(
            textEditingController: controller.openTime,
            title: "Open time",
            hint: "Select open time",
          ),

          const SizedBox(
            height: 10,
          ),
          TimePickerField(
            textEditingController: controller.closeTime,
            title: "Close time",
            hint: "Select close time",
          ),
          const SizedBox(
            height: 10,
          ),
      Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0),
      child: AppTextField(
        cities: [
          SelectedListItem(name: 'Food',),
          SelectedListItem(name: 'Grocery',),
          SelectedListItem(name: 'Clothes',),
          SelectedListItem(name:  'F & V',),
          SelectedListItem(name:  'Gifts',),
          SelectedListItem(name: 'Electronics',),
          SelectedListItem(name: 'Toys',),

        ],
        textEditingController: controller.type,
        title: "Type",
        hint: " Tap to select the type",
        isCitySelected: true,
        Option: 'Types',
      ),
    ), const SizedBox(
            height: 10,
          ),
          MyNumberTestForm(icon:Icon(Icons.money) ,mycontroller:controller.delivery ,hint:'Enter delivery price by SP' ,label:'Delivery price' ),
          const SizedBox(
            height: 30,
          ),
          const SizedBox(height: 30,),
          MyButton(
              text: "Sign Up",
              onPressed: () async {
                await controller.signup();
                // await controller.addPost();
                Get.offAll(HomePage());
              }),
          const SizedBox(
            height: 30,
          ),
        ],
      ),
    );
  }
}
