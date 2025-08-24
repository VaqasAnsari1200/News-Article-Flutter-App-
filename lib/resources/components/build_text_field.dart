
import 'package:flutter/material.dart';

class BuildTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final Icon? suffixIcon;

  const BuildTextField({
    super.key,
    this.controller,
    required this.hintText ,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          hintText: hintText,
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }
}
