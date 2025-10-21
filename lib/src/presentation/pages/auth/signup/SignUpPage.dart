import 'package:flutter/material.dart';
import 'package:flutter_indriver/src/presentation/pages/auth/signup/SignUpContent.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SignUpContent());
  }
}
