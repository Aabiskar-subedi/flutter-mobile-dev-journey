import 'package:flutter/material.dart';

import 'package:ui_practice_app/pages/login_page.dart';
import 'package:ui_practice_app/profile_page.dart';
import 'package:ui_practice_app/ui_kits/loginpage_ui_kits.dart';
import 'package:ui_practice_app/pages/settings_page.dart';

import 'package:ui_practice_app/features/simulator8085/simulator.dart';
import 'package:ui_practice_app/features/simulator8085/processor.dart';


const kPrimaryBlue = Color(0xFF2196F3);
const kBg = Color(0xFFF4F5F6);
void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: kPrimaryBlue,
            foregroundColor: Colors.white,
            minimumSize: const Size.fromHeight(48),
            textStyle: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ),
      home: const MenuPage(),
    );
  }
}

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  void _open(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final items = <_MenuItem>[
      _MenuItem("1) Login Page", const LoginPage()),
      _MenuItem("2) Profile Page", const ProfilePage()),
      _MenuItem("3) Settings Page", const SettingsPage()),
      _MenuItem("4) Login UI Page (UI kit)", const LoginPageui()),
      _MenuItem("5) 8085 Simulator UI", const Simulator8085Screen()),
      _MenuItem("6) 8085 Processor Screen UI", const ProcessorScreen()),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryBlue,
        centerTitle: true,
        title: const Text(
          "Menu Page",
          style: TextStyle(color: kBg, fontWeight: FontWeight.w700),
        ),
      ),
      backgroundColor: kBg,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: items.length + 1,
            separatorBuilder: (_, _) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              if (index == 0) return const SizedBox(height: 40);
              final item = items[index - 1];
              return FilledButton(
                onPressed: () => _open(context, item.page),
                child: Text(item.title),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _MenuItem {
  final String title;
  final Widget page;
  const _MenuItem(this.title, this.page);
}