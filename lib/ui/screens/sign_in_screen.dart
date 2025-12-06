import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager/data/model/user_model.dart';
import 'package:task_manager/data/service/network_caller.dart';
import 'package:task_manager/data/utils/urls.dart';
import 'package:task_manager/ui/screens/forgot_pass_email_screen.dart.dart';
import 'package:task_manager/ui/screens/main_bottom_nav_holder_screen.dart';
import 'package:task_manager/ui/screens/sign_up_screen.dart';
import 'package:task_manager/ui/utils/controller/auth_controller.dart';
import 'package:task_manager/ui/widgets/screen_background.dart';
import 'package:task_manager/ui/widgets/snackbar_bar_message.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  static const String name = "/sign-in";

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  final TextEditingController _emailTEController = TextEditingController();
  final TextEditingController _passwordTEController = TextEditingController();
  bool _signInProgress = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Form(
            key: _globalKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              spacing: 8,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 60),
                Text(
                  "Get Started with",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: 8),
                TextFormField(
                  controller: _emailTEController,
                  validator: (String? value) {
                    if (value?.trim().isEmpty ?? true) {
                      return "Enter a your email";
                    }
                    if (EmailValidator.validate(value!) == false) {
                      return "Enter a vaild email address ";
                    }
                    return null;
                  },
                  decoration: InputDecoration(hintText: "Email"),
                ),

                TextFormField(
                  controller: _passwordTEController,
                  validator: (String? value) {
                    if (value?.isEmpty ?? true) {
                      return "Enter a your password";
                    }
                    if (value!.length <= 7) {
                      return "Enter a password more then 6 letters";
                    }

                    return null;
                  },
                  decoration: InputDecoration(hintText: "Password"),
                ),
                SizedBox(height: 8),
                Visibility(
                  visible: _signInProgress == false,
                  replacement: Center(
                    child: CircularProgressIndicator(color: Colors.green),
                  ),
                  child: FilledButton(
                    onPressed: _onTapSignInButton,
                    child: Icon(Icons.arrow_circle_right_outlined),
                  ),
                ),
                SizedBox(height: 24),
                Center(
                  child: Column(
                    children: [
                      TextButton(
                        onPressed: _onTapForgotPasswordButton,
                        child: Text("Forgot Password?"),
                      ),
                      RichText(
                        text: TextSpan(
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.5,
                          ),
                          text: "Don't have account?",
                          children: [
                            TextSpan(
                              style: TextStyle(color: Colors.orange),
                              text: "Sign Up",
                              recognizer: TapGestureRecognizer()
                                ..onTap = _onTapSignUpButton,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _onTapSignInButton() {
    if (_globalKey.currentState!.validate()) {
      _signIn();
    }
  }

  Future<void> _signIn() async {
    _signInProgress = true;
    setState(() {});

    Map<String, dynamic> requestBody = {
      "email": _emailTEController.text.trim(),
      "password": _passwordTEController.text,
    };

    NetworkResponse response = await NetworkCaller.postRequest(
      Urls.loginUrl,
      body: requestBody,
    );

    if (response.isSuccess) {
      UserModel userModel = UserModel.fromJson(response.body["data"]);

      String accessToken = response.body["token"];

      AuthController.saveUserData(accessToken, userModel);
      _signInProgress = false;
      setState(() {});
      Navigator.pushReplacementNamed(context, MainBottomNavHolderScreen.name);
    } else {
      showSnackBarMessage(response.errorMessage, context);
    }
  }

  _onTapSignUpButton() {
    Navigator.pushNamed(context, SignUpScreen.name);
  }

  _onTapForgotPasswordButton() {
    Navigator.pushNamed(context, ForgotPasswordEmailScreen.name);
  }
}
