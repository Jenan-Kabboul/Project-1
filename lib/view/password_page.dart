import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:project1/service/change_password_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PasswordPage extends StatefulWidget {
  const PasswordPage({super.key});

  @override
  State<PasswordPage> createState() => _PasswordPageState();
}

class _PasswordPageState extends State<PasswordPage> {
  final TextEditingController currentPasswordController =
      TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  Future<String> _getToken() async {
    final prefs = GetIt.instance<SharedPreferences>();
    return prefs.getString('token') ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: Color(0xff436850),
        title: const Text(
          "Change Password",
          style: TextStyle(
              fontFamily: "AncizarSerif",
              fontSize: 25,
              fontWeight: FontWeight.w600,
              color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset("assets/images/Picsart_25-08-20_02-33-25-838.png"),
            // Current password field
            Padding(
              padding: const EdgeInsets.only(right: 20, top: 50, left: 20),
              child: TextField(
                controller: currentPasswordController,
                obscureText: _obscureCurrent,
                decoration: InputDecoration(
                  fillColor: const Color(0xff436850),
                  labelStyle: const TextStyle(color: Color(0xff436850)),
                  labelText: 'Enter the current password',
                  prefixIcon: Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    icon: Icon(_obscureCurrent
                        ? Icons.visibility_off
                        : Icons.visibility),
                    onPressed: () {
                      setState(() {
                        _obscureCurrent = !_obscureCurrent;
                      });
                    },
                  ),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xff436850))),
                ),
              ),
            ),
            const SizedBox(height: 25),
            // New password field
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: newPasswordController,
                obscureText: _obscureNew,
                decoration: InputDecoration(
                  labelStyle: const TextStyle(color: Color(0xff436850)),
                  labelText: 'Enter the new password',
                  prefixIcon: const Icon(Icons.lock_open),
                  suffixIcon: IconButton(
                    icon: Icon(
                        _obscureNew ? Icons.visibility_off : Icons.visibility),
                    onPressed: () {
                      setState(() {
                        _obscureNew = !_obscureNew;
                      });
                    },
                  ),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xff436850))),
                ),
              ),
            ),
            const SizedBox(height: 25),
            // Confirm password field
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: confirmPasswordController,
                obscureText: _obscureConfirm,
                decoration: InputDecoration(
                  labelStyle: const TextStyle(color: Color(0xff436850)),
                  labelText: 'Confirm the new password',
                  prefixIcon: const Icon(Icons.lock_reset),
                  suffixIcon: IconButton(
                    icon: Icon(_obscureConfirm
                        ? Icons.visibility_off
                        : Icons.visibility),
                    onPressed: () {
                      setState(() {
                        _obscureConfirm = !_obscureConfirm;
                      });
                    },
                  ),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(color: Color(0xff436850))),
                ),
              ),
            ),
            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: () async {
                final currentPassword = currentPasswordController.text.trim();
                final newPassword = newPasswordController.text.trim();
                final confirmPassword = confirmPasswordController.text.trim();

                if (newPassword != confirmPassword) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text(" The new password is not identical ")),
                  );
                  return;
                }

                final token = await _getToken();
                if (token.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Token not found!")),
                  );
                  return;
                }

                final success = await changePassword(
                    currentPassword, newPassword, confirmPassword);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: success
                        ? Colors.green
                        : Colors.red, // أخضر للنجاح، أحمر للخطأ
                    content: Text(
                      success
                          ? "The password has been successfully changed"
                          : "The current password is incorrect",
                      style: TextStyle(
                          color: Colors.white), // جعل النص أبيض للوضوح
                    ),
                    duration: Duration(seconds: 3),
                    behavior: SnackBarBehavior.floating, // اختياري - لمظهر أفضل
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)), // اختياري
                  ),
                );
              },
              child: Text("Update",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                backgroundColor: const Color.fromARGB(197, 17, 94, 44),
                minimumSize: const Size(300, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
