import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:m5zon_app/UI/widgets/invintory_widgets/mobile_store_widgets/category_widgets/custom_botton_category.dart';
import 'package:m5zon_app/UI/widgets/invintory_widgets/mobile_store_widgets/custom_snakbar.dart';
import 'package:m5zon_app/controllers/page_controller/invintory_controller/mobile_invintory_controller/category_controller/category_controller.dart';
import 'package:provider/provider.dart';

import 'package:m5zon_app/UI/widgets/consts/custom_text.dart';
import 'package:m5zon_app/UI/widgets/invintory_widgets/mobile_store_widgets/category_widgets/custom_text_filed_mobile.dart';
import 'package:m5zon_app/UI/widgets/invintory_widgets/mobile_store_widgets/category_widgets/icon_picker.dart';

class AddCategory extends StatefulWidget {
  AddCategory({super.key});

  @override
  State<AddCategory> createState() => _AddCategoryState();
}

class _AddCategoryState extends State<AddCategory> {
  final _formKey = GlobalKey<FormState>();

  Future<void> selectCategoryIcon(BuildContext context) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
          child: const IconPicker(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.read<CategoryController>();

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Material(
        child: Container(
          height: MediaQuery.of(context).size.height * 0.5,
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomText(
                    text: "Add Category",
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),

                  const Gap(10),

                  CustomText(
                    text: "Category Name",
                    fontSize: 16,
                    fontWeight: FontWeight.normal,
                    color: Colors.black,
                  ),

                  const Gap(10),

                  CustomTextFiled_mobile(
                    hintText: "Enter Category Name",
                    controller: controller.categoryNameController,
                    validator: controller.validateCategoryName,
                  ),

                  const Gap(20),

                  const CustomText(
                    text: "Icons",
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),

                  const Gap(10),
                  Selector<CategoryController, IconData?>(
                    selector: (context, controller) => controller.selectedIcon,
                    builder: (context, selectedIcon, child) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: () => selectCategoryIcon(context),
                            child: Container(
                              height: 55,
                              width: 65,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3F5F7),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: selectedIcon == null
                                      ? Colors.red
                                      : const Color(0xFFDB3022),
                                ),
                              ),
                              child: Icon(
                                selectedIcon ?? Icons.add_rounded,
                                size: 28,
                                color: const Color(0xFF07131F),
                              ),
                            ),
                          ),

                          if (selectedIcon == null)
                            const Padding(
                              padding: EdgeInsets.only(top: 6),
                              child: Text(
                                'Please select an icon',
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),

                  const Spacer(),

                  CustomBottonCategory(
                    onPressed: () {
                      FocusScope.of(context).unfocus();

                      final isValid =
                          _formKey.currentState?.validate() ?? false;
                      final hasIcon = controller.selectedIcon != null;

                      if (isValid && hasIcon) {
                        controller.clearForm();
                        Navigator.pop(context);
                        CustomSnackBar_mobile.show(
                          context: context,
                          type: SnackBarType.success,
                          title: "Success",
                          message: "Category added successfully.",
                        );
                      }
                    },
                    text: "Add Category",
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
