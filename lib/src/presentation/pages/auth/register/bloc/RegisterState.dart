import 'package:americlean_app/src/presentation/utils/BlocFormItem.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class RegisterState extends Equatable {

 final Blocformitem name;
 final Blocformitem lastname;
 final Blocformitem email;
 final Blocformitem phone;
 final Blocformitem password;
 final Blocformitem confirmPassword;  
 final GlobalKey<FormState>? formkey;


 const RegisterState({

  this.name = const Blocformitem(error: 'ingresa el nombre'),
  this.lastname = const Blocformitem(error: 'ingresa el apellido'),
  this.email = const Blocformitem(error: 'ingresa el email'),
  this.phone = const Blocformitem(error: 'ingresa el telefono'),
  this.password = const Blocformitem(error: 'ingresa el password'),
  this.confirmPassword = const Blocformitem(error: 'confirma la contraseña'),
  this.formkey,
 });


 RegisterState copyWith({


 Blocformitem? name,
 Blocformitem? lastname,
 Blocformitem? email,
 Blocformitem? phone,
 Blocformitem? password,
 Blocformitem? confirmPassword,  
 GlobalKey<FormState>? formkey

 }) {
  return RegisterState(
    name: name ?? this.name,
    lastname: lastname ?? this.lastname,
    email: email ?? this.email,
    phone: phone ?? this.phone,
    password: password ?? this.password,
    confirmPassword: confirmPassword ?? this.confirmPassword,
    formkey: formkey
   

  );
 }


 @override
  List<Object?> get props => [name, lastname, email, phone, password, confirmPassword];
 
}