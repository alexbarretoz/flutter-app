import 'package:americlean_app/src/presentation/pages/auth/login/bloc/LoginBloc.dart';
import 'package:americlean_app/src/presentation/pages/auth/login/bloc/LoginEvent.dart';
import 'package:americlean_app/src/presentation/pages/auth/login/bloc/LoginState.dart';
import 'package:americlean_app/src/presentation/utils/BlocFormItem.dart';
import 'package:americlean_app/src/presentation/widgets/DefaultButton.dart';
import 'package:americlean_app/src/presentation/widgets/DefaultTextField.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Logincontent extends StatelessWidget {

  LoginState state;



  Logincontent(this.state);

  @override
  Widget build(BuildContext context) {
    return Form(
      key: state.formkey,

      child: Stack(
        children: [
          Container(
            height: MediaQuery.of(context).size.height,
            width:  MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [
                  Color.fromARGB(255, 12, 38, 145),
                  Color.fromARGB(255, 34, 156, 249),
                ]
              ) ,
      
      
            ),
            padding: EdgeInsets.only(left: 12),
      
      
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start, // horizontal
              mainAxisAlignment: MainAxisAlignment.center, // vertical
              children: [
                
                _textLoginRotated(),
                SizedBox(height: 100),
      
                _textRegisterRotated(context),
                SizedBox(height: MediaQuery.of(context).size.height * 0.25),
      
      
      
              ],
      
            ),
      
      
          ),
      
          Container(
            height: MediaQuery.of(context).size.height,
            margin: EdgeInsets.only(left: 60, bottom: 60) ,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [
                  Color.fromARGB(255, 14, 29, 166),
                  Color.fromARGB(255, 30, 112, 227),
                ]
              ) ,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(35), bottomLeft: Radius.circular(35)),
      
            ),
            child: Container(
             
              margin: EdgeInsets.only(top: 0, bottom: 0, left: 25, right: 25 ),
             
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height:50),
                    _textWelcome('Welcome'),
                   
                    _textWelcome('Back...'),
                
                   _imageLog(),
                
                   _textLogin(),
                
                    
                
                 DefaultTextfield(
                  onChanged: (text) {
                    context.read<LoginBloc>().add(EmailChanged(email: Blocformitem(value: text)));
                  },

                validator: (value) {
                  return state.email.error;
                }, 

                text: 'Email', 
                 icon: Icons.email_outlined
                 ),
                
                DefaultTextfield(
                  onChanged: (text) {
                    context.read<LoginBloc>().add(PasswordChanged(password: Blocformitem(value: text)));
                  },

                  validator: (value){
                    return state.password.error;
                  },


                text: 'Password', 
                 icon: Icons.lock_outline,
                 margin: EdgeInsets.only( top:20, left: 20 , right: 20 ),
                 ),
                 
                SizedBox(height: MediaQuery.of(context).size.height * 0.2),
                 
                Defaultbutton(
                  text: 'Login',
                  onPressed: () {

                    if (state.formkey!.currentState!.validate()) {
                       context.read<LoginBloc>().add(FormSubmit());

                    }
                    else {
                      print ('El formulario no es valido');

                    }
                   
                  },
                  color: const Color.fromARGB(255, 81, 210, 243),
                  textcolor: Colors.white,
                           
                ),
                
                 _separatorOr(),
                
                  SizedBox(height: 10),
                
                 _textDontHaveAccount(context),
                
                  SizedBox(height: 50)
                
                
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget _textDontHaveAccount(BuildContext context) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Dont have Account?',
            style: TextStyle(
            color: Colors.grey[100],
            fontSize: 17

            ), 

            ),

          SizedBox( width:7),
            GestureDetector(
            onTap: (){
              Navigator.pushNamed(context, 'register');
            },
            child: Text(
              'Sing up Now',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 17
            
              ),
            
              ),
          ),
        ],
      );

  }


  Widget _separatorOr() {
    return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                Container(
                  width: 20,
                  height: 1,
                  color: Colors.white,
                  margin:EdgeInsets.only(right: 5) ,
                ),

                Text(
                    'O',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17

                    ),
                ),

                Container(
                  width: 20,
                  height: 1,
                  color: Colors.white,
                  margin:EdgeInsets.only(left: 5) ,
                ),


                ],
              );
  }

  Widget _textLogin() {
    return Text('Log in',
        style: TextStyle(
          fontSize: 24,
          color: Colors.white,
          fontWeight: FontWeight.bold
    
        ),
        );

  }

  Widget _imageLog() {
     return Container(
        alignment: Alignment.centerRight,
        margin: EdgeInsets.only(top: 20, bottom: 40),
        child: Image.asset(
          'assets/img/logo.png',
          width: 250,
          
          
        ),
      );


  }


  Widget _textWelcome(String text) {
    return Text(
        text,
      style: TextStyle(
        fontSize: 30,
        color: Colors.white,
        fontWeight: FontWeight.bold
                
      ),  
      );
  }

  Widget _textRegisterRotated(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, 'register');

      },
      child: RotatedBox(
                  quarterTurns: 1,
                  child: Text(
                    'Sing up',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                  
                  
                    ),
                  ),
                ),
    );


  }

  Widget _textLoginRotated() {
      return RotatedBox( 
        quarterTurns: 1 ,
        child: Text(
          'Login',
          style: TextStyle(
            color: Colors.white,
            fontSize: 27,
            fontWeight:FontWeight.bold
        
        
          ),
          
        ),
      );
  }


}