import 'package:flutter/material.dart';
import '../../constans/Color.dart';

class MyNewTextForm extends StatelessWidget {
  final String hint;
  final String label;
  final Widget? icon;
  final TextEditingController mycontroller;

  const MyNewTextForm({
    super.key,
    required this.hint,
    required this.label,
    required this.icon,
    required this.mycontroller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Container(
        decoration: BoxDecoration( border: Border.all(width: 0,color: Colors.black),
          color: Colors.white.withOpacity(0.95),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: TextFormField(
          controller: mycontroller,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey.shade500),
            suffixIcon: icon,
            suffixIconColor: MyColors.primary,
            labelText: label,
            floatingLabelBehavior: FloatingLabelBehavior.auto,
            labelStyle: TextStyle(
              color: MyColors.primary,
              fontWeight: FontWeight.w600,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(25),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }
}
