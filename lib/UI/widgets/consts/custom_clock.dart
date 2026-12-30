import 'package:flutter/material.dart';
import 'package:m5zon_app/controllers/const_controller/clock_controller.dart';
import 'package:provider/provider.dart';

class CustomClock extends StatelessWidget {
  const CustomClock({super.key});
  @override
  Widget build(BuildContext context) {
    return Selector<ClockController, String>(
      selector: (context, controller) => controller.currentTime,
      builder: (context, currentTime, child) {
        return FittedBox(
          fit: BoxFit.scaleDown,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFECEFF1),
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              currentTime,
              style: const TextStyle(
                fontSize: 14.4,
                fontWeight: FontWeight.w600,
                color: Color(0xFF263238),
                letterSpacing: 1,
              ),
            ),
          ),
        );
      },
    );
  }
}
