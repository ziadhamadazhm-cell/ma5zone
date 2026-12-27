import 'package:flutter/material.dart';

class CustomTextfiled extends StatelessWidget {
  const CustomTextfiled({
    super.key,
    required this.hintText,
    required this.labelText,
    required this.isPassword,
    this.obscureText = false,
    this.onVisibilityChanged,
    this.validator,
    this.controller, this.onEditingComplete, this.textInputAction,
  });

  final String hintText;
  final String labelText;
  final bool isPassword;
  final bool obscureText;
  final String? Function(String?)? validator;
  final VoidCallback? onVisibilityChanged;
  final TextEditingController? controller;
  final VoidCallback? onEditingComplete;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      /// Added onEditingComplete and textInputAction properties to the TextFormField
      onEditingComplete:  onEditingComplete,
      textInputAction: textInputAction,

      controller: controller,
      /// Set obscureText based on whether the field is a password field
      /// if it's a password field, use the obscureText property; otherwise, set it to false
      obscureText: isPassword ? obscureText : false,
      validator: validator,
      decoration: InputDecoration(
        labelText: labelText,
        labelStyle: const TextStyle(color: Colors.grey),
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.grey),


        

        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  obscureText
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
                onPressed: onVisibilityChanged,
              )
            : null,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.grey),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Colors.blue,
            width: 2,
          ),
        ),
      ),
    );
  }
}
