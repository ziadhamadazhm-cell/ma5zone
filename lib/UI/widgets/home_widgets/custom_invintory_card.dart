import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_text.dart';

class CustomInvintoryCard extends StatelessWidget {
  const CustomInvintoryCard({
    super.key,
    required this.title,
    required this.dec,
    required this.icon,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final String dec;
  final IconData icon;
  final Color color;
 final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: isSelected ? 1.04 : 1.0,
      duration: const Duration(milliseconds: 200),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: const LinearGradient(
              colors: [Colors.white, Color(0xFFECF9FF)],
            ),
            border: Border.all(
              color: isSelected ? color : Colors.grey.shade300,
              width: isSelected ? 2.5 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: isSelected
                    ? color.withOpacity(0.2)
                    : Colors.grey.withOpacity(0.1),
                blurRadius: isSelected ? 12 : 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: color.withOpacity(0.2),
                ),
                child: Icon(icon, color: color, size: 25),
              ),
              const Gap(10),
              CustomText(
                text: title,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              CustomText(
                text: dec,
                fontSize: 13,
                fontWeight: FontWeight.normal,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
