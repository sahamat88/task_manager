import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:task_manager/data/service/network_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/screens/reset_password_screen.dart';
import 'package:task_manager/ui/screens/sign_in_screen.dart';
import 'package:task_manager/ui/widgets/centered_circular_progress.dart';
import 'package:task_manager/ui/widgets/screen_background.dart';
import 'package:task_manager/ui/widgets/snackbar_bar_message.dart';

class ForgotPasswordVerifyOtpScreen extends StatefulWidget {
  const ForgotPasswordVerifyOtpScreen({super.key, required this.email});
  final String email;
  static const String name = "/forgot-password-verify-otp";

  @override
  State<ForgotPasswordVerifyOtpScreen> createState() =>
      _ForgotPasswordVerifyOtpScreenState();
}

class _ForgotPasswordVerifyOtpScreenState
    extends State<ForgotPasswordVerifyOtpScreen> {
  final TextEditingController _otpController = TextEditingController();
  bool _otpInProgress = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 10,
            children: [
              SizedBox(height: 120),
              Text(
                'Pin varification',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                'A 6 digit varification code send to your email address',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              SizedBox(height: 20),

              PinCodeTextField(
                controller: _otpController,
                appContext: context,
                pastedTextStyle: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                length: 6,
                obscureText: false,
                blinkWhenObscuring: true,
                animationType: AnimationType.fade,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(5),
                  fieldHeight: 50,
                  fieldWidth: 40,
                  activeFillColor: Colors.white,
                ),
                cursorColor: Colors.black,
                animationDuration: const Duration(milliseconds: 300),
                enableActiveFill: true,
                keyboardType: TextInputType.number,
              ),

              SizedBox(height: 10),
              Visibility(
                visible: _otpInProgress == false,
                replacement: CenteredCircularProgress(),
                child: FilledButton(
                  onPressed: _submitButton,
                  child: Icon(Icons.arrow_forward_sharp, size: 25),
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: RichText(
                  text: TextSpan(
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                    text: 'Have Account?',
                    children: [
                      TextSpan(
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          color: Colors.deepPurple,
                        ),
                        text: ' Sign in',
                        recognizer: TapGestureRecognizer()
                          ..onTap = _signInButton,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _signInButton() {
    Navigator.pushNamed(context, SignInScreen.name);
  }

  void _submitButton() {
    if (_otpController.text.trim().isEmpty) {
      return showSnackBarMessage('Enter your OTP', context);
    } else {
      _getOtpData();
    }
  }

  Future<void> _getOtpData() async {
    String otp = _otpController.text.trim();
    _otpInProgress = true;
    setState(() {});
    NetworkResponse response = await NetworkCaller.getRequest(
      Urls.forgetOtpUrl(widget.email, otp),
    );
    _otpInProgress = false;
    setState(() {});
    if (response.isSuccess) {
      Navigator.pushNamed(
        context,
        ResetPasswordScreen.name,
        arguments: {"email": widget.email, "OTP": otp},
      );
    } else {
   
      showSnackBarMessage(response.errorMessage, context);
    }
  }
}
