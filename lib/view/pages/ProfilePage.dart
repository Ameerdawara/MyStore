import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mystore/constans/Color.dart';
import 'package:mystore/controller/ProfileController.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({Key? key}) : super(key: key);
  ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profile Avatar
            CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                '${controller.MyStore[0]['url']}',
              ),
            ),
            const SizedBox(height: 15),

            // User Name
            Text(
              '${controller.MyStore[0]['name']}',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            // Email
            Text(
              '${FirebaseAuth.instance.currentUser!.email}',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 30),

            // Card with info
            Card(
              shape: RoundedRectangleBorder(
                  side: BorderSide(width: 1, color: Colors.black38),
                  borderRadius: BorderRadius.circular(16)),
              elevation: 3,
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.location_on),
                    title: const Text('City'),
                    subtitle: Text('${controller.MyStore[0]['city']}'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.money),
                    title: const Text('Delivery'),
                    subtitle: Text('${controller.MyStore[0]['delivery']} SP'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.type_specimen),
                    title: const Text('Type'),
                    subtitle: Text('${controller.MyStore[0]['type']} '),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    _showEditDialog(context);
                  },
                  icon: const Icon(Icons.edit),
                  label: const Text("Edit Profile"),
                  style: ElevatedButton.styleFrom(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    backgroundColor: MyColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    controller.logOut();
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text("Logout"),
                  style: OutlinedButton.styleFrom(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showEditDialog(BuildContext context) {
    TextEditingController deliveryController =
    TextEditingController(text: controller.MyStore[0]['delivery'].toString());

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Edit Delivery"),
          content: TextField(
            controller: deliveryController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Delivery Price",
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Get.back(); // Close dialog
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
                onPressed: () async {
                  await controller.MyStore[0].reference.update({
                    'delivery': int.parse(deliveryController.text),
                  });
                  Get.back(); // Close dialog
                },

              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }
}
