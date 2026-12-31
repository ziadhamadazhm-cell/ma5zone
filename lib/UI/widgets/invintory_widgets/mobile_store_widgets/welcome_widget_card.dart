import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_text.dart';

class WelcomeWidget extends StatelessWidget {
  const WelcomeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 9),
          ),
        ],
        color: Color(0xFF057860),
        borderRadius: BorderRadius.circular(20),
      ),
      width: double.infinity,
      height: 120,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomText(
              text: "Welcome To Your Inventory 🖐️",
              fontSize: 16,
              fontWeight: FontWeight.normal,
              color: Colors.white,
            ),
            const Gap(5),
            CustomText(
              text: "Ready for sale",
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            const Gap(5),
            const CustomText(
              text: "Choose the operation you would like to start.",
              fontSize: 14,
              fontWeight: FontWeight.normal,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
