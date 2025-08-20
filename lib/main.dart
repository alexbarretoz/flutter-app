import 'package:americlean_app/blocProviders.dart';
import 'package:americlean_app/injection.dart';
import 'package:americlean_app/src/presentation/pages/auth/login/LoginPage.dart';

import 'package:americlean_app/src/presentation/pages/auth/register/RegisterPage.dart';

//import 'package:americlean_app/src/presentation/pages/login/bloc/LoginBloc.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependecies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: blocProviders,
      child: MaterialApp(
          title: 'Flutter Demo',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          initialRoute: 'login',
          routes: {
            'login': (BuildContext context) => Loginpage(),
            'register': (BuildContext context) => RegisterPage(),
          },
          home: Loginpage()),
    );
  }
}
