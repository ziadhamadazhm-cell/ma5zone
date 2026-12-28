import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:m5zon_app/UI/widgets/consts/custom_botton.dart';
import 'package:m5zon_app/factory/inventory_page_factory.dart';
import 'package:provider/provider.dart';

import 'package:m5zon_app/UI/widgets/consts/custom_text.dart';
import 'package:m5zon_app/UI/widgets/home_widgets/custom_invintory_card.dart';
import 'package:m5zon_app/controllers/page_controller/home_controller/home_controller.dart';
import 'package:m5zon_app/data/invintory_types.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = context.read<HomeController>();
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => homeController.clearSelection(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8FAF9),

        body: SafeArea(
          child: Consumer<HomeController>(
            builder: (context, controller, child) {
              return CustomScrollView(
                slivers: [
                  // Header
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/images/logo.svg',
                            width: 100,
                            height: 100,
                          ),

                          const Gap(10),

                          const CustomText(
                            text: 'Stockly',
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),

                          const Gap(25),

                          const CustomText(
                            text: 'All your inventory are here.',
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),

                          const Gap(10),

                          const CustomText(
                            text:
                                'Please choose your inventory type to continue.',
                            fontSize: 16,
                            fontWeight: FontWeight.normal,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Inventory Grid
                  SliverPadding(
                    padding: const EdgeInsets.all(16),
                    sliver: SliverGrid(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            mainAxisExtent: 180,
                          ),
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final item = InventoryTypes.all[index];

                        return CustomInvintoryCard(
                          title: item.name,
                          dec: item.description,
                          icon: item.icon,
                          color: item.color,
                          isSelected: controller.isSelected(item.id),
                          onTap: () {
                            controller.selectInventory(item);
                          },
                        );
                      }, childCount: InventoryTypes.all.length),
                    ),
                  ),

                  const SliverToBoxAdapter(child: Gap(20)),
                ],
              );
            },
          ),
        ),

        // Continue Button
        bottomNavigationBar: Selector<HomeController, bool>(
          selector: (context, controller) => controller.hasSelection,

          builder: (context, hasSelection, child) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  height: 55,
                  width: double.infinity,
                  child: CustomBotton(
                    text: 'Continue',
                    onPressed: hasSelection
                        ? () {
                            final selected = context
                                .read<HomeController>()
                                .selectedInventory!;

                            Navigator.pushAndRemoveUntil(
                              context,
                              CupertinoPageRoute(
                                builder: (_) =>
                                    InventoryPageFactory.getPage(selected),
                              ),
                              (route) => false,
                            );
                          }
                        : null,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
