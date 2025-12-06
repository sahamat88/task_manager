import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task_manager/ui/screens/sign_in_screen.dart';
import 'package:task_manager/ui/screens/update_profile_screen.dart';
import 'package:task_manager/ui/utils/controller/auth_controller.dart';

class TMAppBar extends StatelessWidget implements PreferredSizeWidget {
  const TMAppBar({super.key, this.fromUpdateProfile = false});

  final bool fromUpdateProfile;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final user = AuthController.user;

    Widget _buildAvatar() {
      final String? photoBase64 = user?.photo;

      if (photoBase64 == null || photoBase64.isEmpty) {
        return const Icon(Icons.person, color: Colors.white);
      }

      try {
        final bytes = base64Decode(photoBase64);
        return ClipOval(
          child: Image.memory(bytes, fit: BoxFit.cover, width: 40, height: 40),
        );
      } catch (e) {
        debugPrint('Error decoding profile photo: $e');
        return const Icon(Icons.person, color: Colors.white);
      }
    }

    return AppBar(
      backgroundColor: Colors.orange,
      title: GestureDetector(
        onTap: () {
          if (fromUpdateProfile) return;

          Navigator.pushNamed(context, UpdateProfileScreen.name);
        },
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.white24,
              child: _buildAvatar(),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user?.fullName ?? '',
                  style: textTheme.bodyLarge?.copyWith(color: Colors.white),
                ),
                Text(
                  user?.email ?? '',
                  style: textTheme.bodyMedium?.copyWith(color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        IconButton(
          onPressed: () async {
            await AuthController.clearUserData();
            Navigator.pushNamedAndRemoveUntil(
              context,
              SignInScreen.name,
              (predicate) => false,
            );
          },
          icon: const Icon(Icons.logout),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
