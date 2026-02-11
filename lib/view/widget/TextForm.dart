import 'package:flutter/material.dart';
import '../../constans/Color.dart';

class MyTextForm extends StatelessWidget {
  final String hint;
  final String label;
  final Widget? icon;
  final TextEditingController mycontroller;

  const MyTextForm({
    super.key,
    required this.hint,
    required this.label,
    required this.icon,
    required this.mycontroller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: TextFormField(
        controller: mycontroller,
        decoration: InputDecoration(
          hintText: hint,
          suffixIcon: icon,
          suffixIconColor: MyColors.primary,
          label: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          labelStyle:  TextStyle(color: MyColors.primary),
          focusedBorder: OutlineInputBorder(
            borderSide:  BorderSide(color: MyColors.primary, width: 2),
            borderRadius: BorderRadius.circular(20),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
        ),
      ),
    );
  }
}
