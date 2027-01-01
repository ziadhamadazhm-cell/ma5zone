import 'package:flutter/material.dart';
import 'package:m5zon_app/UI/widgets/invintory_widgets/mobile_store_widgets/category_widgets/custom_botton_category.dart';
import 'package:m5zon_app/UI/widgets/invintory_widgets/mobile_store_widgets/custom_snakbar.dart';
import 'package:m5zon_app/controllers/page_controller/invintory_controller/mobile_invintory_controller/category_controller/category_controller.dart';
import 'package:provider/provider.dart';

class IconPicker extends StatelessWidget {
  const IconPicker({super.key});

  static const List<IconData> icons = [
    Icons.category_rounded,
    Icons.inventory_2_rounded,
    Icons.shopping_bag_rounded,
    Icons.shopping_cart_rounded,
    Icons.devices_rounded,
    Icons.phone_android_rounded,
    Icons.computer_rounded,
    Icons.chair_rounded,
    Icons.weekend_rounded,
    Icons.watch_rounded,
    Icons.checkroom_rounded,
    Icons.local_grocery_store_rounded,
    Icons.fastfood_rounded,
    Icons.restaurant_rounded,
    Icons.local_drink_rounded,
    Icons.medical_services_rounded,
    Icons.build_rounded,
    Icons.construction_rounded,
    Icons.electrical_services_rounded,
    Icons.sports_soccer_rounded,
    Icons.directions_car_rounded,
    Icons.home_work_rounded,
    Icons.card_giftcard_rounded,
    Icons.toys_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<CategoryController>(
      builder: (context, controller, child) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Choose Icon",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: icons.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final isSelected = controller.selectedIcon == icons[index];

                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    controller.selectIcon(icons[index]);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF07131F)
                          : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFFDB3022)
                            : Colors.black12,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Icon(
                      icons[index],
                      color: isSelected
                          ? Colors.white
                          : const Color(0xFF07131F),
                      size: 25,
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            CustomBottonCategory(
              onPressed: () {
                if (controller.selectedIcon != null) {
                  Navigator.pop(context);
                } else {
                  CustomSnackBar_mobile.show(
                    context: context,
                    type: SnackBarType.error,
                    title: "Error",
                    message: "Please select an icon before proceeding.",
                  );
                }
              },
              text: "Done",
            ),
          ],
        );
      },
    );
  }
}
