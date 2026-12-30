import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:m5zon_app/UI/pages/auth_pages/login_page.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_snakbar.dart';
import 'package:m5zon_app/controllers/page_controller/auth_controller/sign_in_controller.dart';
import 'package:m5zon_app/UI/widgets/auth_widgets/custom_textfiled.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_botton.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_text.dart';
import 'package:m5zon_app/UI/widgets/consts/text_botton.dart';
import 'package:provider/provider.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final signUpController = context.read<SignUpController>();
    return GestureDetector(
      onTap: () => signUpController.unfocusAll(context),
      child: Form(
        key: _formKey,
        child: Scaffold(
          appBar: AppBar(
            automaticallyImplyActions: true,
            backgroundColor: Colors.white,
          ),
          body: SingleChildScrollView(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Column(
                  children: [
                    const Gap(50),
                    Center(
                      child: Column(
                        children: [
                          Image.asset(
                            "assets/images/logo.svg",
                            width: 100,
                            height: 100,
                          ),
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
                    const Gap(50),
                    CustomText(
                      text: "Please Sign Up To Continue Your Stockly",
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    const Gap(20),
                    CustomTextfiled(
                      controller: signUpController.nameController,
                      focusNode: signUpController.nameFocusNode,
                      onEditingComplete: () =>
                          signUpController.nameFocusNode.unfocus(),
                      textInputAction: TextInputAction.next,
                      hintText: "Enter Your Username",
                      labelText: "Name",
                      isPassword: false,
                      validator: signUpController.validateName,
                    ),
                    const Gap(20),
                    CustomTextfiled(
                      hintText: "Enter Your Email",
                      labelText: "Email",
                      isPassword: false,
                      controller: signUpController.emailController,
                      validator: signUpController.validateEmail,
                      onEditingComplete:
                          signUpController.emailFocusNode.unfocus,
                    ),
                    const Gap(20),
                    Selector<SignUpController, bool>(
                      selector: (_, controller) => controller.obscurePassword,
                      builder: (context, obscureText, _) {
                        return CustomTextfiled(
                          controller: signUpController.passwordController,
                          hintText: "Enter Your Password",
                          labelText: "Password",
                          isPassword: true,
                          validator: signUpController.validatePassword,
                          onEditingComplete:
                              signUpController.passwordFocusNode.unfocus,
                          textInputAction: TextInputAction.next,
                          obscureText: obscureText,
                        );
                      },
                    ),
                    const Gap(20),
                    Selector<SignUpController, bool>(
                      selector: (_, controller) =>
                          controller.obscureConfirmPassword,
                      builder: (context, obscureText, _) {
                        return CustomTextfiled(
                          controller:
                              signUpController.confirmPasswordController,
                          hintText: "Confirm Your Password",
                          labelText: "Confirm Password",
                          isPassword: true,
                          validator: signUpController.validateConfirmPassword,
                          onEditingComplete:
                              signUpController.confirmPasswordFocusNode.unfocus,
                          textInputAction: TextInputAction.done,
                          obscureText: obscureText,
                          onVisibilityChanged: () => signUpController
                              .toggleConfirmPasswordVisibility(),
                        );
                      },
                    ),
                    const Gap(20),
                    Selector<SignUpController, bool>(
                      selector: (context, controller) => controller.isLoading,

                      builder: (context, isLoading, child) {
                        return CustomBotton(
                          text: "Sign Up",
                          isLoading: isLoading,

                          onPressed: isLoading
                              ? null
                              : () async {
                                  if (!_formKey.currentState!.validate())
                                    return;

                                  final success = await signUpController
                                      .signUp();
                                  if (!context.mounted) return;
                                  if (success) {
                                    CustomSnackBar.show(
                                      context: context,
                                      title: "Sign Up Successful",
                                      message:
                                          "Sign Up Successful. Please Login.",
                                          
                                      type: SnackType.success,
                                      duration: const Duration(seconds: 2),
                                    );

                                    Navigator.pushAndRemoveUntil(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => const LoginPage(),
                                      ),
                                      (route) => false,
                                    );
                                  } else {
                                    CustomSnackBar.show(
                                      context: context,
                                      title: "Authentication Error",
                                      message:
                                          signUpController.errorMessage ??
                                          "Something went wrong. Please try again.",
                                      type: SnackType.error,
                                      duration: const Duration(seconds: 2),
                                    );
                                  }
                                },
                        );
                      },
                    ),
                    const Gap(20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CustomText(
                          text: "Already have an account?",
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                        CustomTextBotton(
                          text: "Login",
                          onPressed: () {
                            Navigator.pop(context);
                            context.read<SignUpController>().resetForm();
                          },
                        ),
                      ],
                    ),
                    const Gap(20),
                    CustomText(
                      text: "Thank You",
                      fontSize: 20,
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
