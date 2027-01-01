import 'package:flutter/material.dart';

class CustomFloatActionBotton extends StatelessWidget {
  const CustomFloatActionBotton({
    super.key,
    required this.icon,
    required this.onPressed,
  });
  final Icon icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 55,
      width: 55,
      child: FloatingActionButton(
        onPressed: onPressed,
        child: icon,
        splashColor: Colors.greenAccent,
        backgroundColor: const Color.fromARGB(255, 42, 108, 43),
        elevation: 10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: const Color.fromARGB(255, 42, 108, 43),
            width: 2,
          ),
        ),
      ),
    );
  }
}
