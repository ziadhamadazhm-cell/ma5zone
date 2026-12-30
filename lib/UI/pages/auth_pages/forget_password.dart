import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:m5zon_app/UI/pages/auth_pages/sign_up.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_snakbar.dart';
import 'package:m5zon_app/controllers/page_controller/auth_controller/forget_pass.controller.dart';
import 'package:m5zon_app/UI/widgets/auth_widgets/custom_textfiled.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_botton.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_text.dart';
import 'package:m5zon_app/UI/widgets/consts/text_botton.dart';
import 'package:provider/provider.dart';

class ForgetPassword extends StatelessWidget {
  ForgetPassword({super.key});

  // Form Key
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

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
              key: _formKey,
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
                              : () async {
                                  forgetPassController.Focus_Scope(context);

                                  if (!_formKey.currentState!.validate()) {
                                    return;
                                  }

                                  final success =
                                      await forgetPassController.Reset_pass();

                                  if (!context.mounted) return;

                                  if (success) {
                                    CustomSnackBar.show(
                                      title: "Password Reset",
                                      context: context,
                                      message:
                                          "If an account exists for this email, you will receive a password reset link.",
                                      type: SnackType.success,
                                      duration: const Duration(seconds: 3),
                                    );
                                  } else {
                                    CustomSnackBar.show(
                                      context: context,
                                      title: "Authentication Error",
                                      message:
                                          forgetPassController.errorMessage ??
                                          "Something went wrong. Please try again.",
                                      type: SnackType.error,
                                    );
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
                                          builder: (_) => SignUp(),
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
