import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager/data/service/network_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/screens/sign_in_screen.dart';
import 'package:task_manager/ui/widgets/centered_circular_progress.dart';
import 'package:task_manager/ui/widgets/screen_background.dart';
import 'package:task_manager/ui/widgets/snackbar_bar_message.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({
    super.key,
    required this.email,
    required this.otp,
  });
  final String email;
  final String otp;
  static const String name = "/reset-password";

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPassController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _resetPasswordInProgress = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                spacing: 10,
                children: [
                  SizedBox(height: 120),
                  Text(
                    'Get Started with',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(
                    'Minimum length password 6 character',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  SizedBox(height: 20),
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(hintText: 'Password'),
                    validator: (value) {
                      if (value?.isEmpty ?? true) {
                        return 'Enter your New Password';
                      }
                      if (value!.length < 6) {
                        return 'Enter a password more than 6 letters';
                      } else {
                        return null;
                      }
                    },
                  ),
                  TextFormField(
                    controller: _confirmPassController,
                    decoration: InputDecoration(hintText: 'Confirm Password'),
                    validator: (value) {
                      if (value?.isEmpty ?? true) {
                        return 'Enter your Confirm Password';
                      }
                      if (value != _passwordController.text) {
                        return 'Password mismatched';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  Visibility(
                    visible: _resetPasswordInProgress == false,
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
        ),
      ),
    );
  }

  void _signInButton() {
    Navigator.pushNamed(context, SignInScreen.name);
  }

  void _submitButton() {
    if (_formKey.currentState!.validate()) {
      _resetPassword();
    }
  }

  Future<void> _resetPassword() async {
    _resetPasswordInProgress = true;
    setState(() {});
    Map<String, dynamic> requestBody = {
      "email": widget.email,
      "OTP": widget.otp,
      "password": _confirmPassController.text,
    };

    NetworkResponse response = await NetworkCaller.postRequest(
      Urls.recoveryPasswordUrl,
      body: requestBody,
    );
    _resetPasswordInProgress = false;
    setState(() {});
    if (response.isSuccess) {
      Navigator.pushReplacementNamed(context, SignInScreen.name);
      showSnackBarMessage('Password Change Successful', context);
    } else {
      showSnackBarMessage(response.errorMessage, context);
    }
  }
}
