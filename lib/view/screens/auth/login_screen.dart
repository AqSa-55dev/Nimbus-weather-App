import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nimbus_weather_app/controller/auth_controller.dart';
import 'package:nimbus_weather_app/view/screens/auth/signup_screen.dart';
import '../../../utils/app_assets.dart';
import '../../../utils/app_colors.dart';
import '../../components/custom_button.dart';
import '../../components/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  var loginController = Get.put(AuthController());
  bool isPasswordHidden = true;

  void onEyeTapped() {
    isPasswordHidden = !isPasswordHidden;
    setState(() {});
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _submit(){
    if(!_formKey.currentState!.validate()) return;
      loginController.login(emailController.text, passwordController.text);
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
                  'Welcome back',
                  style: GoogleFonts.sora(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: AppColors.navyBlue,
                  ),
                ),

                const SizedBox(height: 8),

                // Subtitle
                Text(
                  'Log in to see weather for the cities you care about.',
                  style: GoogleFonts.dmSans(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    color: AppColors.greyColor,
                  ),
                ),

                const SizedBox(height: 18),

                // Email Label
                Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                        validator: (v) => AuthController.validateEmail(v?? ''),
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
                        validator: (v)=>
                        (v ?? '').isEmpty
                            ? 'Enter Your Password.'
                            : null,
                        isObscure: isPasswordHidden,
                        suffixIcon: isPasswordHidden
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        onSuffixTap: onEyeTapped,


                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                // Demo hint
                Container(
                  width: double.infinity,
                  height: 44,
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.beigeColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Text(
                      "Demo account: demo@nimbus.app / demo1234", style: GoogleFonts.dmSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: AppColors.orangeColor,
                    ),
                    ),
                  ),

                ),

                const SizedBox(height: 25),
                // Login Button
                // wrap kiya Obx sy taky UI ko pta chaly, jab kisi element ko observal banana hota hai to Obx sy wrap karty hein
                Obx(() {
                  return Column(
                    children: [
                      loginController.isLoading.value
                          ? Center(child: CircularProgressIndicator(),)
                          : SizedBox(
                        width: double.infinity,
                        child: CustomButton(
                          buttonColor: AppColors.blueColor,
                          buttonText: 'Log in ',
                          textColor: AppColors.pureWhite,
                          onButtonTap: () {
                            _submit();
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
                      text: 'New to Nimbus? ',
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
                                  builder: (context) => const SignupScreen(),
                                ),
                              );
                            },
                          text: 'Create Account',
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
