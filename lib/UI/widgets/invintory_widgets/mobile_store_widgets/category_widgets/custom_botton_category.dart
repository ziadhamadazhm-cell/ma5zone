import 'package:flutter/material.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_text.dart';

class CustomBottonCategory extends StatelessWidget {
  const CustomBottonCategory({
    super.key,
    required this.onPressed,
    required this.text,
  });
  final VoidCallback onPressed;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,

        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF137918),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(111),
          ),
        ),
        child: CustomText(
          text: text,
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}
