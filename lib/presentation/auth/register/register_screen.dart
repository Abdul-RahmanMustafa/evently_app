import 'package:evently/common/app_text_style.dart';
import 'package:evently/common/widgets/custom_text_form_filed.dart';
import 'package:evently/gen/assets.gen.dart';
import 'package:evently/models/user_model.dart';
import 'package:evently/services/firebase_auth_service.dart';
import 'package:evently/themes/appcolors.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  static const String routeName = "/registerScreen";

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formState = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController repasswordController = TextEditingController();
  TextEditingController NameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          Localizations.localeOf(context).languageCode == 'ar'
              ? 'إنشاء حساب'
              : 'Register',
        ),
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Form(
            key: _formState,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    Assets.images.png.evently.path,
                    width: 136,
                    height: 186,
                  ),
                  Text("Create your Account"),
                  SizedBox(height: 20.0),
                  CustomTextFormFiled(
                    controller: NameController,
                    label: "Enter Your Name",
                    prefixIcon: Assets.images.svg.userSvg,
                    validator: (p0) {
                      if (p0 == null || p0.isEmpty) {
                        return "Name is required!";
                      }
                      return null;
                    },
                  ),
                  CustomTextFormFiled(
                    controller: emailController,
                    label: "Email",
                    prefixIcon: Assets.images.svg.email,
                    validator: (p0) {
                      if (p0 == null || p0.isEmpty) {
                        return "Email is required!";
                      }
                      return null;
                    },
                  ),

                  CustomTextFormFiled(
                    controller: passwordController,
                    label: "Password",
                    prefixIcon: Assets.images.svg.pass,
                    isPassword: true,
                    validator: (p0) {
                      if (p0 != passwordController.text) {
                        return "Password is not match!";
                      }
                      return null;
                    },
                  ),
                  CustomTextFormFiled(
                    controller: repasswordController,
                    label: "RE-Enter Password",
                    prefixIcon: Assets.images.svg.pass,
                    isPassword: true,
                    validator: (p0) {},
                  ),

                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 24),
                    height: 56,
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () async{
                        bool isValid = _formState.currentState!.validate();

                        if (isValid) {
                          UserModel user = UserModel(
                            email: emailController.text.trim(),
                            password: passwordController.text,
                            name: NameController.text,
                          );
                        await  FirebaseAuthService.register(user);
                          // Register logic here
                        }
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: const Text("Sgin Up"),
                    ),
                  ),

                  RichText(
                    text: TextSpan(
                      children: [
                        const TextSpan(text: "Already Have Account? "),
                        TextSpan(
                          text: "Login",
                          style: Theme.of(context).textTheme.titleSmall!
                              .copyWith(
                                fontSize: 16,
                                color: AppColors.primaryColor,
                                decoration: TextDecoration.underline,
                                decorationColor: AppColors.primaryColor,
                              ),
                        ),
                      ],
                      style: Theme.of(
                        context,
                      ).textTheme.titleSmall!.copyWith(fontSize: 16),
                    ),
                  ),

                  Padding(padding: const EdgeInsets.symmetric(vertical: 24.0)),

                  SizedBox(
                    height: 58,
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: Image.asset(
                        Assets.images.png.google.path,
                        width: 25,
                        height: 25,
                      ),
                      label: Text(
                        "Sgin Up  With Google",
                        style: AppTextStyle.stylew60020(
                          color: AppColors.primaryColor,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: AppColors.primaryColor),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
