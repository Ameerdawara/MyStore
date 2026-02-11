import 'dart:io';
import 'package:path/path.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class AddController extends GetxController{
  TextEditingController productName=TextEditingController();
  TextEditingController des=TextEditingController();
  TextEditingController price=TextEditingController();
  String? url;

// get store id
  String? storeId;
  Future<String?> getStoreIdForCurrentUser() async {
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('Stores')
        .where('uid', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        .limit(1)
        .get();

    if (snapshot.docs.isNotEmpty) {
      return snapshot.docs.first.id; // هذا هو storeId
    }

    return null;

  }

  // add
  Future<void> addProductToStore() async {
    CollectionReference productsRef = FirebaseFirestore.instance
        .collection('Stores')
        .doc(storeId)
        .collection('Products');

    // إضافة المنتج
    await productsRef.add({
    'name': productName.text,
      'price':int.parse(price.text),
      'url' :url,
      'des':des.text
    });
    Get.back();
  }
//get img
  File? file ;

  getimageGallery()async{
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    file = File(image!.path);

    var imagename = basename(file!.path);

    var ref = FirebaseStorage.instance.ref(imagename);
    await ref.putFile(file!);
    url = await ref.getDownloadURL();

  }
  //////////////camera
  getimageCamera()async{
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.camera);
    file = File(image!.path);
    var imagename = basename(file!.path);
    var ref = FirebaseStorage.instance.ref(imagename);
    await ref.putFile(file!);
    url = await ref.getDownloadURL();

  }
  @override
  Future<void> onInit() async {
    storeId= await getStoreIdForCurrentUser();
    // TODO: implement onInit
    super.onInit();
  }
  @override
  void onClose() {
    Get.delete<AddController>();
    super.onClose();
  }
}