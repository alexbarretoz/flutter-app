
import 'package:americlean_app/src/domain/utils/Resource.dart';
import 'package:americlean_app/src/presentation/utils/BlocFormItem.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class LoginState extends Equatable {


  final GlobalKey <FormState>? formkey;
  final Blocformitem email;
  final Blocformitem password;
  final Resource? response;


  const LoginState ({
    this.email = const Blocformitem(error: 'Ingresar el email'),
    this.password = const Blocformitem(error: 'Ingresar el password'),
    this.formkey,
    this.response

  });

 
  LoginState copyWith({
    
    Blocformitem? email,
    Blocformitem? password,
    Resource? response,  
    GlobalKey<FormState>? formkey,
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           

  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      response: response,
      formkey: formkey
    );

  }



  @override
    List<Object?> get props => [email, password, response ];

  
}