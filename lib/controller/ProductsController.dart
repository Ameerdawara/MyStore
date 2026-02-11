import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';

class ProductsController extends GetxController{
  bool loading=true;
  List products=[];
  getdata() async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection("Stores")
          .doc('$storeId')
          .collection('Products')
          .get();
      products.addAll(querySnapshot.docs);
    } catch (e) {
      print("$e========================================");
    }
  }
  //////////////////////////////////////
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
  @override
  Future<void> onInit() async {
    products=[];
    loading = true;
    update();

    storeId = await getStoreIdForCurrentUser();
    await getdata();

    loading = false;
    update();

    super.onInit();
  }
  Future<void> refreshProducts() async {
    loading = true;
    products.clear(); // احذف المنتجات القديمة
    update();

    storeId = await getStoreIdForCurrentUser();
    await getdata();

    loading = false;
    update();
  }

  Future<void> updateProductPrice(String id, double newPrice) async {
    await FirebaseFirestore.instance
        .collection('Products')
        .doc(id)
        .update({'price': newPrice});
    await refreshProducts();
  }

  Future<void> deleteProduct(String id, String imagePath) async {
    // حذف الصورة من Storage
    await FirebaseStorage.instance.ref(imagePath).delete();
    await FirebaseFirestore.instance.collection('products').doc(id).delete();
    await refreshProducts();
  }



}