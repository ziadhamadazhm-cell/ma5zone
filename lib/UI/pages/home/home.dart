import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_text.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Gap(100),
          Center(
            child: Column(
              children: [
                Image.asset("assets/images/logo.svg", width: 100, height: 100),
                const Gap(10),
                const Center(
                  child: CustomText(
                    text: "Stockly",
                    fontSize: 25,
                    fontWeight: .bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
