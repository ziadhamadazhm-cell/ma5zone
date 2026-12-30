import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:m5zon_app/UI/pages/auth_pages/forget_password.dart';
import 'package:m5zon_app/UI/pages/auth_pages/sign_up.dart';
import 'package:m5zon_app/UI/pages/home/home.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_snakbar.dart';
import 'package:m5zon_app/controllers/page_controller/auth_controller/login_controller.dart';
import 'package:m5zon_app/UI/widgets/auth_widgets/custom_textfiled.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_botton.dart';
import 'package:m5zon_app/UI/widgets/consts/custom_text.dart';
import 'package:m5zon_app/UI/widgets/consts/text_botton.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final loginController = context.read<LoginController>();

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        body: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.manual,
          child: SafeArea(
            child: Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Gap(80),

                    Center(
                      child: Image.asset(
                        "assets/images/logo.svg",
                        width: 100,
                        height: 100,
                      ),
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

                    const Gap(80),

                    const CustomText(
                      text: "Welcome Back",
                      fontSize: 23,
                      fontWeight: .bold,
                      color: Colors.black,
                    ),

                    const Gap(20),

                    // Email Field
                    CustomTextfiled(
                      focusNode: loginController.emailFocusNode,
                      onEditingComplete: () {
                        loginController.passwordFocusNode.requestFocus();
                      },
                      textInputAction: TextInputAction.next,
                      controller: loginController.emailController,
                      validator: loginController.validateEmail,
                      hintText: "Enter your email",
                      labelText: "Email",
                      isPassword: false,
                    ),

                    const Gap(20),

                    // Password Field
                    Selector<LoginController, bool>(
                      selector: (context, controller) => controller.obscureText,
                      builder: (context, obscureText, child) {
                        return CustomTextfiled(
                          focusNode: loginController.passwordFocusNode,
                          textInputAction: TextInputAction.done,
                          onEditingComplete: () {
                            loginController.passwordFocusNode.unfocus();
                          },
                          controller: loginController.passwordController,
                          validator: loginController.validatePassword,
                          hintText: "Enter password",
                          labelText: "Password",
                          isPassword: true,
                          obscureText: obscureText,
                          onVisibilityChanged:
                              loginController.obscureTextToggle,
                        );
                      },
                    ),

                    const Gap(20),

                    // Forgot Password
                    Align(
                      alignment: Alignment.centerRight,
                      child: CustomTextBotton(
                        text: "Forgot Password?",
                        onPressed: () {
                          Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) => ForgetPassword(),
                            ),
                          );
                        },
                      ),
                    ),

                    const Gap(30),

                    // Login Button
                    Selector<LoginController, bool>(
                      selector: (context, controller) => controller.isLoading,
                      builder: (context, isLoading, child) {
                        return CustomBotton(
                          text: "Login",
                          isLoading: isLoading,
                          onPressed: isLoading
                              ? null
                              : () async {
                                  FocusScope.of(context).unfocus();

                                  if (!_formKey.currentState!.validate()) {
                                    return;
                                  }

                                  final success = await loginController.login();

                                  if (!context.mounted) return;

                                  if (success) {
                                    CustomSnackBar.show(
                                      title: "Login Successful",
                                      context: context,
                                      message:
                                          "You have been logged in successfully.",
                                      type: SnackType.success,
                                      duration: const Duration(seconds: 2),
                                    );

                                    Navigator.pushReplacement(
                                      context,
                                      CupertinoPageRoute(
                                        builder: (_) => const Home(),
                                      ),
                                    );
                                  } else {
                                    CustomSnackBar.show(
                                      context: context,
                                      title: "Authentication Error",
                                      message:
                                          loginController.errorMessage ??
                                          "Something went wrong. Please try again.",
                                      type: SnackType.error,
                                    );
                                  }
                                },
                        );
                      },
                    ),

                    const Gap(30),

                    // Sign Up
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CustomText(
                          text: "Don't have an account?",
                          fontSize: 16,
                          fontWeight: FontWeight.normal,
                          color: Colors.black,
                        ),
                        CustomTextBotton(
                          text: "Sign Up",
                          onPressed: () {
                            loginController.resetForm();

                            Navigator.push(
                              context,
                              CupertinoPageRoute(
                                builder: (context) => SignUp(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),

                    const Gap(20),

                    const Center(
                      child: CustomText(
                        text: "Thank You",
                        fontSize: 22,
                        fontWeight: .bold,
                        color: Colors.black,
                      ),
                    ),

                    const Gap(20),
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
