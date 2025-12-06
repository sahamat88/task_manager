import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager/data/service/network_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/screens/forgot_pass_verify_otp_screen.dart';
import 'package:task_manager/ui/screens/sign_in_screen.dart';
import 'package:task_manager/ui/widgets/centered_circular_progress.dart';
import 'package:task_manager/ui/widgets/screen_background.dart';
import 'package:task_manager/ui/widgets/snackbar_bar_message.dart';

class ForgotPasswordEmailScreen extends StatefulWidget {
  const ForgotPasswordEmailScreen({super.key});
  static const String name = "/forgot-password-email";

  @override
  State<ForgotPasswordEmailScreen> createState() =>
      _ForgotPasswordEmailScreenState();
}

class _ForgotPasswordEmailScreenState extends State<ForgotPasswordEmailScreen> {
  TextEditingController _emailController = TextEditingController();
  bool _emailVerificationInProgress = false;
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
                'Your Email Address',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                'A 6 digit varification code send to your email address',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(hintText: 'Email'),
              ),
              SizedBox(height: 10),
              Visibility(
                visible: _emailVerificationInProgress == false,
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
    if (_emailController.text.trim().isEmpty) {
      return showSnackBarMessage('Enter your Email', context);
    } else if (EmailValidator.validate(_emailController.text.trim()) == false) {
      return showSnackBarMessage('Enter a valid email address', context);
    } else {
      _emailVerification();
    }
  }

  Future<void> _emailVerification() async {
    String email = _emailController.text.trim();
    _emailVerificationInProgress = true;
    setState(() {});
    NetworkResponse response = await NetworkCaller.getRequest(
      Urls.recoveryEmailUrl(email),
    );
    _emailVerificationInProgress = false;
    setState(() {});
    if (response.isSuccess) {
      Navigator.pushNamed(
        context,
        ForgotPasswordVerifyOtpScreen.name,
        arguments: email,
      );
      showSnackBarMessage('Your Email is Correct', context);
    } else {
      showSnackBarMessage(response.errorMessage, context);
    }
  }
}
