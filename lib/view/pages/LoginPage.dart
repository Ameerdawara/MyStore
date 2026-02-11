

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:lottie/lottie.dart';
import 'package:mystore/view/pages/HomePage.dart';
import 'package:mystore/view/pages/SignUpPage.dart';

import '../../constans/Color.dart';
import '../../controller/LoginController.dart';
import '../widget/MyButton.dart';
import '../widget/TextForm.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    LoginController controller = Get.put(LoginController());
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: Row( mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Log",
              style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
            ),
            Text(
              "in",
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
          Lottie.asset('asset/store.json',height: 250),
          const SizedBox(
            height: 30,
          ),
          MyTextForm(
              hint: "Enter your E_mail",
              icon: const Icon(Icons.email_outlined),
              label: "E_mail",
              mycontroller: controller.email,),
          const SizedBox(
            height: 30,
          ),
          MyTextForm(
              hint: "Enter your password",
              icon: const Icon(Icons.lock_outline),
              label: "Password",
              mycontroller: controller.password),
          InkWell(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
              child: Text("  Forget password ? ",style: TextStyle(color: MyColors.primary),),
            ),
            onTap: (){},
          ),
          const SizedBox(
            height: 25 ,
          ),
          MyButton(
              text: "Log in",
              onPressed: () async {
                await controller.Login();

              }),
          const SizedBox(
            height: 20,
          ),

          const SizedBox(
            height: 30,
          ),
          InkWell(
            onTap: () {
              Get.off(SignUpPage());
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Don't have account ?  ",
                  style: TextStyle(color: Colors.black),
                ),
                Text(
                  "Sing Up",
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
