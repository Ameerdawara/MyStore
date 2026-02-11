import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:lottie/lottie.dart';
import 'package:mystore/view/pages/LoginPage.dart';
import 'package:mystore/view/pages/SignUp2.dart';
import '../../constans/Color.dart';
import '../../controller/SignUpController.dart';
import '../widget/MyButton.dart';
import '../widget/TextForm.dart';

class SignUpPage extends StatelessWidget {
  SignUpPage({super.key});

  final SignUpController controller = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
          Lottie.asset('asset/growth.json',height: 230),
          const SizedBox(
            height: 20,
          ),
          MyTextForm(
              hint: "Enter your Store Name",
              icon: const Icon(Icons.text_snippet_outlined),
              label: "Store Name",
              mycontroller: controller.usrename),

          const SizedBox(
            height: 30,
          ),
          MyTextForm(
              hint: "Enter your E_mail",
              icon: const Icon(Icons.email_outlined),
              label: "E_mail",
              mycontroller: controller.email),
          const SizedBox(
            height: 30,
          ),
          MyTextForm(
              hint: "Enter your password",
              icon: const Icon(Icons.lock_outline),
              label: "Password",
              mycontroller: controller.password),
          const SizedBox(
            height: 30,
          ),
          const SizedBox(height: 30,),
          MyButton(
              text: "Next",
              onPressed: () async {
               Get.to(SignUpPTow());
              }),
          const SizedBox(
            height: 30,
          ),
          InkWell(
            onTap: () {
              Get.off(LoginPage());
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  " have an account ?  ",
                  style: TextStyle(color: Colors.black),
                ),
                Text(
                  "Log In",
                  style: TextStyle(
                      color: MyColors.primary, fontWeight: FontWeight.bold),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}
