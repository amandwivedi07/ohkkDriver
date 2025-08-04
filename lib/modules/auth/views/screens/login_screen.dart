import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:getitgodriver/modules/auth/views/widgets/phone_field.dart';
import 'package:getitgodriver/shared/constants/color.dart';
import 'package:getitgodriver/shared/constants/dimensions.dart';
import 'package:getitgodriver/shared/helper/widgets/buttons.dart';

import 'package:google_fonts/google_fonts.dart';

import '../../../../shared/constants/assets.dart';
import '../../controllers/auth_controller.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final controller = Get.find<AuthController>();
  late String phoneNumber;

  bool isError = false;

  void loginAction() async {
    await controller.verifyPhoneNumber(phoneNumber);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: Dimensions.padding32),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: Get.height / 14,
                  ),
                  Center(
                    child: Image.asset(
                      Assets.imageLogin,
                      fit: BoxFit.cover,
                      height: 230,
                    ),
                  ),
                  const SizedBox(
                    height: Dimensions.padding20,
                  ),
                  Text("Let's get started",
                      style: GoogleFonts.poppins(
                          fontSize: 24,
                          color: AppColors.blackColor,
                          fontWeight: FontWeight.w500)),
                  Text("Driver App",
                      style: GoogleFonts.poppins(
                          fontSize: 24,
                          color: AppColors.blackColor,
                          fontWeight: FontWeight.w500)),
                  Text('verify your account using OTP',
                      style: GoogleFonts.poppins(
                          fontSize: 15,
                          color: AppColors.blackColor,
                          fontWeight: FontWeight.w300)),
                  const SizedBox(
                    height: Dimensions.padding32,
                  ),
                  LoginTextField(
                    inputType: TextInputType.phone,
                    onChanged: (enteredPhone) {
                      final isValid = enteredPhone.isNumericOnly &&
                          enteredPhone.length == 10;
                      setState(() {
                        isError = !isValid;
                      });
                      if (isValid) {
                        phoneNumber = enteredPhone;
                      }
                    },
                    onSaved: (enteredPhone) {
                      setState(() {
                        isError = enteredPhone?.length != 10;
                      });
                      if (enteredPhone?.length == 10) {
                        phoneNumber = enteredPhone!;
                      }
                    },
                    prefix: '+91 | ',
                    hintText: 'Mobile number'.tr,
                    hintTextColor: AppColors.blackColor,
                    radius: 17,
                  ),
                  const SizedBox(
                    height: Dimensions.padding32,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 32),
                    child: Row(
                      children: [
                        Expanded(
                            child: CustomButton(
                                onPressed: () {
                                  loginAction();
                                },
                                buttonTitle: 'Send')),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
