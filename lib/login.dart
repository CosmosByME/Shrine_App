import 'dart:ui';

import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _userNameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          children: [
            const SizedBox(height: 80),
            Column(
              children: <Widget>[
                Image.asset('assets/diamond.png'),
                const SizedBox(height: 16.0),
                Text(
                  "SHRINE",
                  style: Theme.of(context).textTheme.headlineSmall/*?.copyWith(foreground: Paint()..imageFilter = ImageFilter.blur(sigmaX: 4, sigmaY: 4))*/,
                ),
              ],
            ),
            const SizedBox(height: 120.0),
            TextField(
              controller: _userNameController,
              decoration: InputDecoration(labelText: "Username"),
            ),
            const SizedBox(height: 40),
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            const SizedBox(height: 16),
            OverflowBar(
              alignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    _userNameController.clear();
                    _passwordController.clear();
                  },
                  child: Text("CENCEL"),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("NEXT"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
