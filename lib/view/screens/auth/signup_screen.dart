import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../controller/auth_controller.dart';
import '../../../utils/app_assets.dart';
import '../../../utils/app_colors.dart';
import '../../components/custom_button.dart';
import '../../components/custom_text_field.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  // Text Controllers
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  var signupController = Get.put(AuthController());

  bool isPasswordHidden = true;

  void onEyeTapped() {
    isPasswordHidden = !isPasswordHidden;
    setState(() {});
  }

  // Create Account Button
  void onCreateAccountTapped() {
    debugPrint('Create Account button tapped');
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.fromLTRB(24, 56, 24, 36),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Sun Icon
                Container(
                  height: 56,
                  width: 56,
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: AppColors.blueColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: SvgPicture.asset(
                    AppAssets.sunIcon,
                  ),
                ),

                const SizedBox(height: 20),

                // Heading
                Text(
                  'Create your account',
                  style: GoogleFonts.sora(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyBlue,
                  ),
                ),

                const SizedBox(height: 8),

                // Subtitle
                Text(
                  'Save cities and notes, and sync them on every device.',
                  style: GoogleFonts.dmSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: AppColors.greyColor,
                  ),
                ),

                const SizedBox(height: 25),

                // Full Name Label
                Text(
                  'Full name',
                  style: GoogleFonts.dmSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.greyColor,
                  ),
                ),

                const SizedBox(height: 8),

                // Full Name TextField
                CustomTextField(
                  hintText: 'Enter your name',
                  textFieldController: nameController,
                ),

                const SizedBox(height: 18),

                // Email Label
                Text(
                  'Email',
                  style: GoogleFonts.dmSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.greyColor,
                  ),
                ),

                const SizedBox(height: 8),

                // Email TextField
                CustomTextField(
                  hintText: 'Enter your email',
                  textFieldController: emailController,
                ),

                const SizedBox(height: 18),

                // Password Label
                Text(
                  'Password',
                  style: GoogleFonts.dmSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.greyColor,
                  ),
                ),

                const SizedBox(height: 8),

                // Password TextField
                CustomTextField(
                  hintText: 'Enter your password',
                  textFieldController: passwordController,
                  isObscure: isPasswordHidden,
                  suffixIcon: isPasswordHidden
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  onSuffixTap: onEyeTapped,
                ),

                const SizedBox(height: 25),

                // Create Account Button
                Obx(() {
                  return Column(
                    children: [
                      signupController.isRegisterLoading.value
                          ? Center(child: CircularProgressIndicator(),)
                          : SizedBox(
                        width: double.infinity,
                        child: CustomButton(
                          buttonColor: AppColors.blueColor,
                          buttonText: 'Create account',
                          textColor: AppColors.pureWhite,
                          onButtonTap: () {
                            signupController.signup(
                              nameController.text,
                              emailController.text,
                              passwordController.text,
                            );
                          },
                        ),
                      ),
                    ],
                  );
                }),

                const SizedBox(height: 30),

                // Login Text
                Center(
                  child: RichText(
                    text: TextSpan(
                      text: 'Already have an account? ',
                      style: TextStyle(
                        color: AppColors.greyColor,
                        fontSize: 15,
                      ),
                      children: [
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const LoginScreen(),
                                ),
                              );
                            },
                          text: 'Login',
                          style: TextStyle(
                            color: AppColors.blueColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
