import 'package:flutter/material.dart';
import 'package:task_manager/ui/screens/add_new_task_screen.dart';
import 'package:task_manager/ui/screens/forgot_pass_email_screen.dart.dart';
import 'package:task_manager/ui/screens/forgot_pass_verify_otp_screen.dart';
import 'package:task_manager/ui/screens/main_bottom_nav_holder_screen.dart';
import 'package:task_manager/ui/screens/reset_password_screen.dart';
import 'package:task_manager/ui/screens/sign_in_screen.dart';
import 'package:task_manager/ui/screens/sign_up_screen.dart';
import 'package:task_manager/ui/screens/splash_screen.dart';
import 'package:task_manager/ui/screens/update_profile_screen.dart';

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      theme: ThemeData(
        colorSchemeSeed: Colors.orange,
        inputDecorationTheme: InputDecorationTheme(
          fillColor: Colors.white,
          filled: true,
          hintStyle: TextStyle(fontWeight: FontWeight.w400, color: Colors.grey),
          contentPadding: EdgeInsets.symmetric(horizontal: 16),
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(8),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(8),
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(8),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            fixedSize: Size.fromWidth(double.maxFinite),
            padding: EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
          ),
        ),
        textTheme: TextTheme(
          titleLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          labelMedium: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Colors.grey,
          ),
        ),
        scaffoldBackgroundColor: Colors.orange.shade50,
      ),
      routes: <String, WidgetBuilder>{
        SplashScreen.name: (_) => SplashScreen(),
        SignInScreen.name: (_) => SignInScreen(),
        SignUpScreen.name: (_) => SignUpScreen(),
        ForgotPasswordEmailScreen.name: (_) => ForgotPasswordEmailScreen(),
        ForgotPasswordVerifyOtpScreen.name: (_) {
          final email = ModalRoute.of(context)?.settings.arguments as String?;
          return ForgotPasswordVerifyOtpScreen(email: email ?? '');
        },
        ResetPasswordScreen.name: (context) {
          final args =
              ModalRoute.of(context)!.settings.arguments
                  as Map<String, dynamic>;

          return ResetPasswordScreen(email: args["email"], otp: args["OTP"]);
        },
        MainBottomNavHolderScreen.name: (_) => MainBottomNavHolderScreen(),
        AddNewTaskScreen.name: (_) => AddNewTaskScreen(),
        UpdateProfileScreen.name: (_) => UpdateProfileScreen(),
      },
      initialRoute: SplashScreen.name,
    );
  }
}
