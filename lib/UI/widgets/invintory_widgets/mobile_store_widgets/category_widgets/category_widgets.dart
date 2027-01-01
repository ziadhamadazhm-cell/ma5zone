import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_text.dart';

class CategoryWidgets extends StatelessWidget {
  const CategoryWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      height: 180,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12),
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 13.0),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.more_vert_outlined, color: Colors.black45),
                ),

                const Spacer(),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: Colors.redAccent.withOpacity(0.4),
                    ),
                    width: 30,
                    height: 30,
                    child: Icon(Icons.computer, color: Colors.black45),
                  ),
                ),
              ],
            ),
            const Gap(10),
            CustomText(
              text: "Computers",
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            const Gap(5),
            CustomText(
              text: "1 Product",
              fontSize: 15,
              fontWeight: FontWeight.normal,
              color: Colors.black45,
            ),
          ],
        ),
      ),
    );
  }
}
