import 'package:flutter/material.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_text.dart';

class CustomTextBotton extends StatelessWidget {
  const CustomTextBotton({super.key, required this.text, this.onPressed});
  final String text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: CustomText(
        text: text,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black,
        decoration: TextDecoration.underline,
      ),
    );
  }
}
