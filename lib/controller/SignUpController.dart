import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart'; // ⬅️ ضروري لتحويل النص إلى DateTime

class SignUpController extends GetxController {
  TextEditingController usrename = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController city = TextEditingController();
  TextEditingController openTime = TextEditingController();
  TextEditingController closeTime = TextEditingController();
  TextEditingController type = TextEditingController();
  TextEditingController delivery = TextEditingController();

  CollectionReference Stores = FirebaseFirestore.instance.collection('Stores');

  Future<void> signup() async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: email.text.trim(),
        password: password.text.trim(),
      );
      print(" User Created: ${credential.user?.uid}");

      await addPost(); // ⬅ أضف بيانات المتجر بعد التسجيل

    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        print('كلمة المرور ضعيفة جداً.');
      } else if (e.code == 'email-already-in-use') {
        print('البريد الإلكتروني مستخدم مسبقاً.');
      } else {
        print('حدث خطأ: ${e.message}');
      }
    } catch (e) {
      print("خطأ غير متوقع: $e");
    }
  }
  Future<void> addPost() {
    // تحويل الوقت من النص إلى DateTime
    DateTime? openDateTime = _parseTime(openTime.text);
    DateTime? closeDateTime = _parseTime(closeTime.text);
    if (openDateTime == null || closeDateTime == null) {
      print(" تنسيق الوقت غير صحيح");
      return Future.error("تنسيق الوقت غير صحيح");
    }
    return Stores.add({
      'uid':FirebaseAuth.instance.currentUser!.uid,
      'name': usrename.text.trim(),
      'email': email.text.trim(),
      'open_time': Timestamp.fromDate(openDateTime),
      'close_time': Timestamp.fromDate(closeDateTime),
      'delivery': int.tryParse(delivery.text.trim()) ?? 0,
      'city': city.text.trim(),
      'type': type.text.trim(),
      'url': 'https://images.unsplash.com/photo-1637729423800-0fbe5923e9f6?q=80&w=385&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'created_at': FieldValue.serverTimestamp(), // اختياري
    }).then((value) {
      print(" بيانات المتجر أُضيفت بنجاح");
    }).catchError((error) {
      print(" فشل في إضافة البيانات: $error");
    });
  }


  DateTime? _parseTime(String input) {
    try {
      return DateFormat.jm().parse(input); // "jm" = 12-hour مثل "8:30 PM"
    } catch (e) {
      print("خطأ في تحويل الوقت: $e");
      return null;
    }
  }

  @override
  void onClose() {
    usrename.dispose();
    email.dispose();
    password.dispose();
    city.dispose();
    openTime.dispose();
    closeTime.dispose();
    type.dispose();
    delivery.dispose();
    super.onClose();
  }
}
