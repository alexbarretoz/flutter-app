import 'package:americlean_app/src/presentation/pages/auth/register/RegisterContent.dart';
import 'package:americlean_app/src/presentation/pages/auth/register/bloc/RegisterBloc.dart';
import 'package:americlean_app/src/presentation/pages/auth/register/bloc/RegisterState.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageStage();
}

class _RegisterPageStage extends State<RegisterPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<Registerbloc, RegisterState>(
        builder: (context, state) {
          return Registercontent(state);
        },
      ),
    );
  }
}
