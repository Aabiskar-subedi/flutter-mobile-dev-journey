import 'package:flutter/material.dart';
import '../ui_kits/app_text.dart';
import '../ui_kits/app_button.dart';
import '../ui_kits/app_colors.dart';

class LoginPageui extends StatefulWidget {
  const LoginPageui({super.key});

  @override
  State<LoginPageui> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPageui> {
  final email = TextEditingController();
  final name = TextEditingController();
  final phone = TextEditingController();

  @override
  void dispose() {
    email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg, // ✅ background from UI kit
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 60),
            const Text("Login", style: AppText.title),
            const SizedBox(height: 8),
            const Text("Welcome back", style: AppText.hint),
            const SizedBox(height: 20),

            TextField(
              controller: email,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: "Email",
                labelStyle: const TextStyle(
                  color: Color.fromARGB(255, 122, 124, 128),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color.fromARGB(255, 2, 2, 3),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color.fromARGB(255, 2, 2, 3),
                    width: 2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: name,
              keyboardType: TextInputType.name,
              decoration: InputDecoration(
                labelText: "name",
                labelStyle: const TextStyle(
                  color: Color.fromARGB(255, 122, 124, 128),
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color.fromARGB(255, 2, 2, 3),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color.fromARGB(255, 122, 124, 128),
                    width: 2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: phone,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "phone number",
                labelStyle: const TextStyle(color: AppColors.subText),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(  color: Color.fromARGB(255, 2, 2, 3)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color.fromARGB(255, 122, 124, 128),
                    width: 2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.center,
              child: TextButton(
                onPressed: () {},
                child: const Text("Forgot password?"),
              ),
            ),

            const SizedBox(height: 20),
            AppButton(
              text: "Sign In",
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Email: ${email.text}\nName: ${name.text}\nPhone: ${phone.text}",
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
