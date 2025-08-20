import 'package:americlean_app/src/domain/useCases/auth/AuthUseCases.dart';
import 'package:americlean_app/src/domain/useCases/auth/LoginUseCase.dart';
import 'package:americlean_app/src/domain/utils/Resource.dart';
import 'package:americlean_app/src/presentation/pages/auth/login/bloc/LoginEvent.dart';
import 'package:americlean_app/src/presentation/pages/auth/login/bloc/LoginState.dart';
import 'package:americlean_app/src/presentation/utils/BlocFormItem.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState>{

  Authusecases authUseCases;
  final formkey = GlobalKey<FormState>();



  LoginBloc(this.authUseCases): super(LoginState()){

    on<LoginInitEvent>((event, emit) {

     emit(state.copyWith(formkey: formkey)); 

    });

    on<EmailChanged>((event, emit) {

      emit(
        state.copyWith(
          email: Blocformitem(
            value: event.email.value,
            error: event.email.value.isEmpty ? 'ingresa el email' : null

          ), 
          formkey: formkey
        )
      );
    });

    on<PasswordChanged>((event, emit) {
      emit(
        state.copyWith(
          password: Blocformitem(
            value: event.password.value,
            error: 
            event.password.value.isEmpty 
            ? 'ingresa el password'
            : event.password.value.length < 6
            ? 'minimo 6 caracteres'
            : null

          ),
          formkey: formkey

        )

      );
      
    });


    on<FormSubmit>((event, emit) async {
      print('Email: ${state.email.value}');
      print('Password: ${state.password.value}');
      emit(
        state.copyWith(
          response: Loading(),
          formkey: formkey
        )
      );
      
      
      Resource response = await authUseCases.login.run(state.email.value, state.password.value);
      emit(
        state.copyWith(
          response: response,
          formkey: formkey
        )
      );
     
      
    });








  }

}