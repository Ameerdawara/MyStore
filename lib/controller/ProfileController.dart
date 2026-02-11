import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mystore/controller/AddController.dart';
import 'package:mystore/controller/ProductsController.dart';
import 'package:mystore/view/pages/LoginPage.dart';

class ProfileController extends GetxController{

  List MyStore = [] ;
  getdata() async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("Stores")
          .where("uid",isEqualTo: FirebaseAuth.instance.currentUser!.uid)
      .limit(1)
          .get();
      MyStore.addAll(querySnapshot.docs);
    } catch (e) {
      print("$e========================================");
    }
  }
  onInit(){
    getdata();
    super.onInit();
  }

  logOut()async{
    await FirebaseAuth.instance.signOut();
    GoogleSignIn googleSignIn = GoogleSignIn();
    googleSignIn.disconnect();
    Get.offAll(LoginPage());
    Get.delete<AddController>();
    Get.delete<ProfileController>();
    Get.delete<ProductsController>();
  }
}