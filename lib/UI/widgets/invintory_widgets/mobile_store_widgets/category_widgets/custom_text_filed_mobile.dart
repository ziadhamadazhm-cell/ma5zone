import 'package:flutter/material.dart';

class CustomTextFiled_mobile extends StatelessWidget {
  const CustomTextFiled_mobile({
    super.key,
    required this.hintText,
    this.controller,
    this.validator,
  });
  final String hintText;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,

      child: TextFormField(
        controller: controller,
        validator: validator,
        decoration: InputDecoration(
          hintText: hintText,
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(111),
            gapPadding: 2,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(111),
            gapPadding: 2,
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(111),
            gapPadding: 2,
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: const Color.fromARGB(255, 19, 121, 24),
              width: 3,
            ),
            borderRadius: BorderRadius.circular(111),
            gapPadding: 2,
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red.shade400),
            borderRadius: BorderRadius.circular(111),
            gapPadding: 2,
          ),
        ),
      ),
    );
  }
}
