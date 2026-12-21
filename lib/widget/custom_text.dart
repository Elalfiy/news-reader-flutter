import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? Function(String?)? validator;
  final TextEditingController controller;

  CustomText({
    super.key,
    required this.icon,
    required this.label,
    this.validator,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
       controller: controller,

       decoration: InputDecoration(
        labelText: label,
        prefixIcon:Icon(icon),

        border: OutlineInputBorder(

          borderRadius: BorderRadius.circular(20),
        )
       ),

       
    );

  }
}
