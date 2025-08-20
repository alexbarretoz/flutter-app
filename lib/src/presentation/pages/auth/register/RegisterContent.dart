import 'package:americlean_app/src/presentation/pages/auth/register/bloc/RegisterBloc.dart';
import 'package:americlean_app/src/presentation/pages/auth/register/bloc/RegisterEvent.dart';
import 'package:americlean_app/src/presentation/pages/auth/register/bloc/RegisterState.dart';


import 'package:americlean_app/src/presentation/utils/BlocFormItem.dart';
import 'package:americlean_app/src/presentation/widgets/DefaultButton.dart';
import 'package:americlean_app/src/presentation/widgets/DefaultTextFieldOutlined.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Registercontent extends StatelessWidget {


  RegisterState state;


  Registercontent(this.state);

  @override
  Widget build(BuildContext context) {
    return Form(
      key: state.formkey,

      child: Stack(
        children: [
      
          Container(
            //todo el alto y ancho
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            padding: EdgeInsets.only(left: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                             
                colors:[
                  Color.fromARGB(255, 14, 29, 166),
                  Color.fromARGB(255, 30, 112, 227),
      
      
                ]
                )
            ) ,
      
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, // horizontal
              mainAxisAlignment: MainAxisAlignment.center, // vertical
      
              children: [
                _textLoginRotated(context),
                SizedBox(height: 100),
                _textRegisterRotated(),
                SizedBox(height: MediaQuery.of(context).size.height * 0.25), //funciona en cualquier pantalla
      
      
      
              ],
      
            ),
      
          ),
      
          Container(
            margin: EdgeInsets.only(left: 60, bottom: 35),
            
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(35),
                bottomLeft: Radius.circular(35)
      
              ),
              gradient: LinearGradient(
                begin: Alignment.centerRight,
                end: Alignment.bottomLeft,
             
                colors: [
                  
                  Color.fromARGB(255, 245, 245, 245),
                  Color.fromARGB(255, 189, 189, 189),
                ]
              
              
              )
      
           ),
      
           child: Stack(
             children: [
              _imageBackground(context),
      
               SingleChildScrollView(
                 child: Column(
                  children: [
                 
                    _imageBanner(),
                    DefaultTextfieldOutlined(
                      text: 'Name',
                    
                      icon: Icons.person_outlined,
                      margin: EdgeInsets.only(left: 20, right: 50 , top:0),
                      onChanged: (text) {
                          context.read<Registerbloc>().add(NameChanged(name: Blocformitem(value: text)));
                      },
                      validator: (value){
                        return state.name.error;
                      },
      
                      ),
                 
                      DefaultTextfieldOutlined(
                      text: 'Last Name', 
                      icon: Icons.person_2_outlined,
                      margin: EdgeInsets.only(left: 20, right: 50 , top:15),
                      onChanged: (text) {
                         context.read<Registerbloc>().add(LastnameChanged(lastname: Blocformitem(value: text)));
      
                      },
                      validator: (value){
                        return state.lastname.error;
                      },
      
                      ),
                 
                      DefaultTextfieldOutlined(
                      text: 'Email', 
                      icon: Icons.email_outlined,
                      margin: EdgeInsets.only(left: 20, right: 50 , top:15),
                      onChanged: (text) {
                         context.read<Registerbloc>().add(EmailChanged(email: Blocformitem(value: text)));
      
                      },
                      validator: (value){
                        return state.email.error;
                      },
                      ),
                 
                 
                      DefaultTextfieldOutlined(
                      text: 'Phone', 
                      icon: Icons.phone_outlined,
                      margin: EdgeInsets.only(left: 20, right: 50 , top:15),
                      onChanged: (text) {
                         context.read<Registerbloc>().add(PhoneChanged(phone: Blocformitem(value: text)));
      
                      },
                      validator: (value){
                        return state.phone.error;
                      },
                      ),
                 
                      DefaultTextfieldOutlined(
                      text: 'Password', 
                      icon: Icons.lock_clock_outlined,
                      margin: EdgeInsets.only(left: 20, right: 50 , top:15),
                      onChanged: (text) {
                         context.read<Registerbloc>().add(PasswordChanged(password: Blocformitem(value: text)));
      
                      },
                      validator: (value){
                        return state.password.error;
                      },
                      ),
                 
                      DefaultTextfieldOutlined(
                      text: 'Confirm Password', 
                      icon: Icons.lock_clock_outlined,
                      margin: EdgeInsets.only(left: 20, right: 50 , top:15),
                       onChanged: (text) {
                         context.read<Registerbloc>().add(ConfirmPasswordChanged(confirmPassword: Blocformitem(value: text)));
      
                      },
                      validator: (value){
                        return state.confirmPassword.error;
                      },
                      ),
                 
                      Defaultbutton(
                        onPressed: () {
      
                          if (state.formkey!.currentState!.validate()) {
                            context.read<Registerbloc>().add(FormSubmit());
                            context.read<Registerbloc>().add(FormReset());
      
                          }
      
                        },
                        text: 'Create user',
                        margin: EdgeInsets.only(top: 30 , left: 60, right: 60),
                        ),
                 
                 
                    SizedBox(height:25),
                 
                     _separatorOr(),
                    SizedBox(height:10),
                     _textIAlreadyHaveAccount(context)
                 
                  ],
                 
                 
                 ),
               ),
             ],
           ),
      
      
          ),
      
          //_imageBackground(context)
      
      
        ],
      
      ),
    );

  }

  Widget _imageBackground(BuildContext context) {
    return Container(

      alignment: Alignment.bottomCenter,
      margin: EdgeInsets.only(bottom: 50),
      child: Image.asset('assets/img/logo.png',
      width: MediaQuery.of(context).size.width * 0.6,
      height: MediaQuery.of(context).size.height * 0.4,
      opacity: AlwaysStoppedAnimation(0.3),
            
      ),
      
    );

  }
  
  Widget _textIAlreadyHaveAccount(BuildContext context){
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        Text(
          'Ya tienes cuenta?',
          style: TextStyle(
            color: Colors.grey[100],
            fontSize: 16
          ),
        ),

        SizedBox(width: 5),

         GestureDetector(
          onTap: (){
            Navigator.pop(context);

          },

           child: Text(
            'Log in',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
               fontSize: 16
            ),
                   ),
         ),


      ],
    );

  }


  
  Widget _separatorOr() {
    return Row (
      mainAxisAlignment: MainAxisAlignment.center,
      
      children: [
        Container(
          width: 25,
          height: 1,
          color:  Colors.white,
          margin: EdgeInsets.only(right: 5),
        ),
        
        Text (
          'o',
          style: TextStyle(
            color: Colors.white,
            fontSize: 17

          ),
        ),

      Container(
            width: 25,
            height: 1,
            color:  Colors.white,
            margin: EdgeInsets.only(left: 5),
          ),
      ],
      
      );
  }

  Widget _imageBanner(){
    return Container(
      margin: EdgeInsets.only(top:60, right: 20),
      alignment: Alignment.center,
      child: Image.asset(
        'assets/img/logo.png',
        width: 250,
        height: 180,
        
        
        ),

    );
  }


Widget _textRegisterRotated() {
    return RotatedBox(
      
      quarterTurns:1,
      child: Text(
        'Register',
        style: TextStyle(
          fontSize: 27,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),

      ),
  
    );

  }



  Widget _textLoginRotated(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);


      },
      child: RotatedBox(
        
        quarterTurns:1,
        child: Text(
          'Login',
          style: TextStyle(
            fontSize: 24,
            color: Colors.white,
            
          ),
      
        ),
        
      ),
    );

  }



}