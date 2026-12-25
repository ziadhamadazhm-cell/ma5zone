import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:m5zon_app/controllers/page_controller/login_controller.dart';
import 'package:m5zon_app/widgets/auth_widgets/custom_textfiled.dart';
import 'package:m5zon_app/widgets/consts/custom_botton.dart';
import 'package:m5zon_app/widgets/consts/custom_text.dart';
import 'package:m5zon_app/widgets/consts/text_botton.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final loginController = context.read<LoginController>();

    return Scaffold(
      body: SafeArea(
        child: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () => loginController.focusOut(context),
          child: Form(
            key: loginController.formKey,
            child: SingleChildScrollView(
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

                    CustomTextfiled(
                      
                      onEditingComplete: () => loginController.emailFocusNode.requestFocus(),
                      textInputAction: TextInputAction.next,
                      controller: loginController.emailController,
                      validator: (value) {
                        return loginController.validateEmail(value);
                      },
                      hintText: "Enter your email",
                      labelText: "Email",
                      isPassword: false,
                    ),

                    const Gap(20),

                    Selector<LoginController, bool>(
                      selector: (context, controller) => controller.obscureText,
                      builder: (context, obscureText, child) {
                        return CustomTextfiled(
                          textInputAction: TextInputAction.done,
                          onEditingComplete: () => loginController.passwordFocusNode.unfocus(),
                          controller: loginController.passwordController,
                          validator: (value) {
                            return loginController.validatePassword(value);
                          },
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

                    Align(
                      alignment: Alignment.centerRight,
                      child: CustomTextBotton(
                        text: "Forgot Password?",
                        onPressed: () {},
                      ),
                    ),

                    const Gap(30),

                    Selector<LoginController, bool>(
                      selector: (context, controller) => controller.isLoading,
                      builder: (context, isLoading, child) {
                        return CustomBotton(
                          text: "Login",
                          isLoading: isLoading,
                          onPressed: isLoading ? null : loginController.login,
                        );
                      },
                    ),

                    const Gap(30),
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
