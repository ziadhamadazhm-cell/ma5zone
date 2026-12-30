import 'package:flutter/material.dart';

class CustomBottomLogout extends StatelessWidget {
  const CustomBottomLogout({super.key, this.onPressed});
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      icon: Icon(
        color: Colors.red,
        size: 30,
        Icons.logout,
        shadows: [
          BoxShadow(
            color: const Color.fromARGB(
              255,
              0,
              0,
              0,
            ).withOpacity(0.2),
            blurRadius: 2,
            offset: const Offset(0, 2),
          ),
        ],
      ),
    );
  }
}