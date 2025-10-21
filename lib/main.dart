import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_indriver/src/presentation/pages/auth/signin/SignInPage.dart';
import 'package:flutter_indriver/src/presentation/pages/auth/signin/bloc/SignInBloc.dart';
import 'package:flutter_indriver/src/presentation/pages/auth/signin/bloc/SignInEvent.dart';
import 'package:flutter_indriver/src/presentation/pages/auth/signup/SignUpPage.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignInBloc()..add(SigninInitEvent()),
      child: MaterialApp(
        title: 'InDriver App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        initialRoute: 'signIn',
        routes: {
          'signIn': (BuildContext context) => const SignInPage(),
          'signUp': (BuildContext context) => const SignUpPage(),
        },
      ),
    );
  }
}
