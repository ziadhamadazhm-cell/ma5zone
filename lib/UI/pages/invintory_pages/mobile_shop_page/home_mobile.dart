import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:m5zon_app/UI/pages/auth_pages/login_page.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_aleart_dialog.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_botton_logout.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_clock.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_text.dart';
import 'package:m5zon_app/controllers/page_controller/invintory_controller/mobile_invintory_controller/home_controller_mobile.dart';

class HomeMobile extends StatelessWidget {
  HomeMobile({super.key});

  @override
  Widget build(BuildContext context) {
    final home_controller = HomeControllerMobile();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.nightlight_round),
              color: Color(0xFF263238),
            ),

            const CustomClock(),
          ],
        ),
        backgroundColor: Colors.white,
        actions: [
          Flexible(
            child: CustomText(
              text:
                  'Welcome, ${HomeControllerMobile().currentUserName ?? 'User'} ❤️',
              fontSize: 16,
              fontWeight: FontWeight.normal,
              color: const Color.fromARGB(255, 24, 43, 58),
              decoration: TextDecoration.underline,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          const Gap(12),

          CustomBottomLogout(
            onPressed: () {
              showDialog(
                context: context,
                builder: (dialogContext) {
                  return CustomAlertDialog(
                    icon: Icons.logout_rounded,
                    title: 'Logout',
                    message: 'Are you sure you want to log out?',
                    confirmText: 'Logout',
                    cancelText: 'Cancel',
                    onConfirm: () async {
                      Navigator.pop(dialogContext);

                      await home_controller.logout();

                      if (!context.mounted) return;

                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                        (route) => false,
                      );
                    },
                  );
                },
              );
            },
          ),

          const SizedBox(width: 12),
        ],
      ),
    );
  }
}
