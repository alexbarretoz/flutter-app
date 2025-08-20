import 'package:americlean_app/src/presentation/pages/auth/register/bloc/RegisterEvent.dart';
import 'package:americlean_app/src/presentation/pages/auth/register/bloc/RegisterState.dart';
import 'package:americlean_app/src/presentation/utils/BlocFormItem.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Registerbloc extends Bloc<RegisterEvent, RegisterState>{


  final formkey = GlobalKey<FormState>();

  Registerbloc() : super( RegisterState()) {
    on<RegisterInitEvent> ((event, emit) {
      
      emit(state.copyWith( formkey: formkey));
    });

    on<NameChanged>((event, emit) {
      emit(
        state.copyWith(
         name:Blocformitem(
          value: event.name.value,
          error: event.name.value.isEmpty ? 'Ingresa el nombre' : null

         ),
         formkey: formkey

        )

      );
    });


    on<LastnameChanged>((event, emit) {
      emit(
        state.copyWith(
         lastname:Blocformitem(
          value: event.lastname.value,
          error: event.lastname.value.isEmpty ? 'Ingresa el Apellido' : null

         ),
         formkey: formkey

        )

      );
    });



    on<EmailChanged>((event, emit) {
      emit(
        state.copyWith(
         email:Blocformitem(
          value: event.email.value,
          error: event.email.value.isEmpty ? 'Ingresa el email' : null

         ),
         formkey: formkey

        )

      );
    });


     on<PhoneChanged>((event, emit) {
      emit(
        state.copyWith(
         phone:Blocformitem(
          value: event.phone.value,
          error: event.phone.value.isEmpty ? 'Ingresa el telefono' : null

         ),
         formkey: formkey

        )

      );
    });



    on<PasswordChanged>((event, emit) {
      emit(
        state.copyWith(
         password:Blocformitem(
          value: event.password.value,
          error: event.password.value.isEmpty 
            ? 'Ingresa el Password' 
            :event.password.value.length < 6
              ?'Mas de 6 caracteres'
              : null

         ),
         formkey: formkey
        )
      );
    });


    on<ConfirmPasswordChanged>((event, emit) {
      emit(
        state.copyWith(
         confirmPassword:Blocformitem(
          value: event.confirmPassword.value,
          error: event.confirmPassword.value.isEmpty 
            ? 'Confirma el password' 
            :event.confirmPassword.value.length < 6
              ? 'Mas de 6 caracteres'
              : event.confirmPassword.value != state.password.value 
              ? 'los password no coinciden'
              : null

         ),
         formkey: formkey
        )
      );
    });


    on<FormSubmit>((event, emit) {
      print('Name: ${state.name.value}');
      print('LastName: ${state.lastname.value}');
      print('email: ${state.email.value}');
      print('phone: ${state.phone.value}');
      print('password: ${state.password.value}');
      print('confirm: ${state.confirmPassword.value}');
    });


    on<FormReset>((event, emit) {
      state.formkey?.currentState?.reset();
    });










  }
}