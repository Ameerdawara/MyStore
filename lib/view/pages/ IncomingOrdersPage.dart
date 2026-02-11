import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mystore/constans/Color.dart';
import 'package:mystore/view/pages/PreparingPage.dart';
import 'package:mystore/view/widget/MyLoading.dart';

class IncomingOrdersPage extends StatelessWidget {
  IncomingOrdersPage({Key? key}) : super(key: key);
  final TextEditingController _reasonController = TextEditingController();

  //  دالة للحصول على اسم المتجر
  Future<String?> getStoreNameForCurrentUser() async {
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection('Stores')
        .where('uid', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
        .limit(1)
        .get();

    if (snapshot.docs.isNotEmpty) {
      return snapshot.docs.first['name'];
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<String?>(
      future: getStoreNameForCurrentUser(),
      builder: (context, storeSnapshot) {
        if (storeSnapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: MyLoading());
        }

        if (storeSnapshot.hasError || storeSnapshot.data == null) {
          return const Center(child: Text("حدث خطأ أثناء جلب اسم المتجر."));
        }
        final storeName = storeSnapshot.data!;
        return StreamBuilder<QuerySnapshot>(
          stream: FirebaseFirestore.instance
              .collection("Orders")
              .where('storeName', isEqualTo: storeName)
              .where(
                'state',
                isEqualTo: 0,
              )
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: MyLoading());
            }

            if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            }

            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(child: Text("لا توجد طلبات واردة حالياً."));
            }

            final orders = snapshot.data!.docs;

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final data = orders[index].data() as Map<String, dynamic>;

                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: const BorderSide(
                      color: Colors.black,
                      width: 1,
                    ),
                  ),
                  elevation: 3,
                  color: Colors.white,
                  shadowColor: Colors.grey.withOpacity(0.15),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['productName'] ?? 'Unknown Product',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: MyColors.primary,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 20,
                          children: [
                            Text(
                              "Quantity: ${data['numberOfProduct'] ?? 0}",
                              style: const TextStyle(
                                  fontSize: 16, color: Colors.black87),
                            ),
                            Text(
                              "Price: ${data['price'] ?? 0} SP",
                              style: const TextStyle(
                                  fontSize: 16, color: Colors.black87),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Additions:',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '${data['additions']}',
                          style: const TextStyle(fontSize: 15),
                        ),
                        const SizedBox(height: 20),
                        orders[index]['state'] == 0
                            ? Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: () async {
                                      try {
                                        await FirebaseFirestore.instance
                                            .collection(
                                                'Orders') // 👈 غيّر اسم المجموعة إذا لزم
                                            .doc(orders[index].id)
                                            .update({'state': 1});

                                        print('✅ تم تحديث الحقل" بنجاح');
                                      } catch (e) {
                                        print(
                                            '❌ حدث خطأ أثناء تحديث الحقل: $e');
                                      }

                                      ///Notification


                                    },
                                    icon:
                                        const Icon(Icons.check_circle_outline),
                                    label: const Text("Accept"),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green.shade600,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  ElevatedButton.icon(
                                    onPressed: () async {
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return AlertDialog(
                                            title:
                                                const Text("Enter the reason"),
                                            content: TextField(
                                              controller: _reasonController,
                                              decoration: const InputDecoration(
                                                hintText: "The reason ",
                                              ),
                                            ),
                                            actions: [
                                              TextButton(
                                                onPressed: () =>
                                                    Navigator.pop(context),
                                                // إغلاق بدون حفظ
                                                child: const Text("Cancel"),
                                              ),
                                              ElevatedButton(
                                                onPressed: () async {
                                                  CollectionReference
                                                      Notification =
                                                      FirebaseFirestore.instance
                                                          .collection(
                                                              'Notification');
                                                  final reason =
                                                      _reasonController.text
                                                          .trim();
                                                  await FirebaseFirestore
                                                      .instance
                                                      .collection(
                                                          "Notification")
                                                      .add({
                                                    'uid': orders[index]
                                                        ['customerId'],
                                                    "reason":
                                                        reason ?? 'No Item',
                                                    'productName': orders[index]
                                                        ['productName'],
                                                    'storeName': orders[index]
                                                        ['storeName'],
                                                    'isRead': false,
                                                    "timestamp": FieldValue
                                                        .serverTimestamp(),
                                                  });

                                                  Navigator.pop(
                                                      context); // إغلاق الـ Dialog
                                                  _reasonController.clear();
                                                  await FirebaseFirestore
                                                      .instance
                                                      .collection(
                                                          'Orders')
                                                      .doc(orders[index].id)
                                                      .update({'state': -1});
                                                },
                                                child: const Text("Okay"),
                                              ),
                                            ],
                                          );
                                        },
                                      );
                                    },
                                    icon: const Icon(Icons.cancel_outlined),
                                    label: const Text("Reject"),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red.shade600,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : Text(
                                'Preparing....',
                                style: TextStyle(
                                    fontSize: 18, color: MyColors.primary),
                              ),
                        const SizedBox(height: 20),
                        Text('${orders[index]['date'].toDate()}')
                      ],
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }
}
