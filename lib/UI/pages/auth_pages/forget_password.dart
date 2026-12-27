import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:m5zon_app/UI/pages/auth_pages/sign_up.dart';
import 'package:m5zon_app/controllers/page_controller/auth_controller/forget_pass.controller.dart';
import 'package:m5zon_app/UI/widgets/auth_widgets/custom_textfiled.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_botton.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_text.dart';
import 'package:m5zon_app/UI/widgets/consts/text_botton.dart';
import 'package:provider/provider.dart';

class ForgetPassword extends StatelessWidget {
  ForgetPassword({super.key});

  // Form Key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final forgetPassController = context.read<ForgetPassController>();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: Colors.white,
      ),

      body: GestureDetector(
        onTap: () => forgetPassController.Focus_Scope(context),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  children: [
                    const Gap(59),

                    // Logo
                    Center(
                      child: Column(
                        children: [
                          Image.asset(
                            "assets/images/logo.svg",
                            width: 100,
                            height: 100,
                          ),

                          const Gap(10),

                          const CustomText(
                            text: "Stockly",
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),

                    const Gap(30),

                    // Description
                    const CustomText(
                      text:
                          "Please enter your email address to reset your password.",
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),

                    const Gap(30),

                    // Email Field
                    CustomTextfiled(
                      hintText: "Enter Your Email",
                      labelText: "Email",
                      isPassword: false,
                      controller: forgetPassController.emailController,
                      onEditingComplete: () {
                        forgetPassController.Focus_Scope(context);
                      },
                      textInputAction: TextInputAction.done,
                      validator: forgetPassController.validateEmail,
                    ),

                    const Gap(30),

                    // Reset Password Button
                    Selector<ForgetPassController, bool>(
                      selector: (_, controller) => controller.isLoading,
                      builder: (context, isLoading, child) {
                        return CustomBotton(
                          text: "Reset Password",
                          isLoading: isLoading,
                          onPressed: isLoading
                              ? null
                              : () {
                                  if (formKey.currentState!.validate()) {
                                    forgetPassController.forget_pass();
                                  }
                                },
                        );
                      },
                    ),

                    const Gap(20),

                    // Login Navigation
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CustomText(
                          text: "Remember your password?",
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),

                        CustomTextBotton(
                          onPressed: () {
                            forgetPassController.resetForm();

                            Navigator.popUntil(
                              context,
                              (route) => route.isFirst,
                            );
                          },
                          text: "Login",
                        ),
                      ],
                    ),

                    const Gap(10),

                    // Sign Up Navigation
                    Selector<ForgetPassController, bool>(
                      selector: (_, controller) => controller.isLoading,
                      builder: (context, isLoading, child) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const CustomText(
                              text: "Don't have an account?",
                              fontSize: 16,
                              fontWeight: FontWeight.normal,
                              color: Colors.black,
                            ),

                            CustomTextBotton(
                              onPressed: isLoading
                                  ? null
                                  : () {
                                      forgetPassController.resetForm();

                                      Navigator.push(
                                        context,
                                        CupertinoPageRoute(
                                          builder: (_) => const SignUp(),
                                        ),
                                      );
                                    },
                              text: "Sign Up",
                            ),
                          ],
                        );
                      },
                    ),

                    const Gap(20),

                    const CustomText(
                      text: "Thank You",
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
