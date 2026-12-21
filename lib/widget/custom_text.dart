import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? Function(String?)? validator;
  final TextEditingController controller;
  final bool obscure;

  CustomText({
    super.key,
    required this.icon,
    required this.label,
    this.validator,
    required this.controller,
    this.obscure = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
       controller: controller,
       obscureText: obscure,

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
