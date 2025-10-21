import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_indriver/src/presentation/pages/auth/signin/SignInContent.dart';
import 'package:flutter_indriver/src/presentation/pages/auth/signin/bloc/SignInBloc.dart';
import 'package:flutter_indriver/src/presentation/pages/auth/signin/bloc/SignInState.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  SignInBloc? _bloc;

  @override
  Widget build(BuildContext context) {
    _bloc = BlocProvider.of<SignInBloc>(context);

    return Scaffold(
      body: BlocBuilder<SignInBloc, SignInState>(
        builder: (context, state) {
          return SignInContent(_bloc);
        },
      ),
    );
  }
}
