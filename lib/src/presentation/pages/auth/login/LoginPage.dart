import 'package:americlean_app/src/domain/utils/Resource.dart';
import 'package:americlean_app/src/presentation/pages/auth/login/LoginContent.dart';
import 'package:americlean_app/src/presentation/pages/auth/login/bloc/LoginBloc.dart';
import 'package:americlean_app/src/presentation/pages/auth/login/bloc/LoginState.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginPageState();
}

class _LoginPageState extends State<Loginpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        //backgroundColor: Color.fromARGB(255, 156, 156, 156),
        body: BlocListener<LoginBloc, LoginState>(
          listener: (context, state) {
            final response = state.response;
            if (response is ErrorData){
              print('Error Data: ${response.message}');
            }

             else if (response is Success){
              print('Succes Data: ${response.data}');
            }

            // TODO: implement listener
          },
          child: BlocBuilder<LoginBloc, LoginState>(
            builder: (context, state) {
              final response = state.response;

              if(response is Loading) {
                return Stack(
                  children: [
                    Logincontent(state),
                    Center(
                      child: CircularProgressIndicator(),
                    ),
                  ],
                );
              }

              return Logincontent(state);
            },
          ),
    ));
  }
}
