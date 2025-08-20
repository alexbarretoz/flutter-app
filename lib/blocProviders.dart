import 'package:americlean_app/injection.dart';
import 'package:americlean_app/src/domain/useCases/auth/AuthUseCases.dart';
import 'package:americlean_app/src/presentation/pages/auth/login/bloc/LoginBloc.dart';
import 'package:americlean_app/src/presentation/pages/auth/login/bloc/LoginEvent.dart';
import 'package:americlean_app/src/presentation/pages/auth/register/bloc/RegisterBloc.dart';
import 'package:americlean_app/src/presentation/pages/auth/register/bloc/RegisterEvent.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

List<BlocProvider> blocProviders = [
   BlocProvider<LoginBloc>(create:(context) => LoginBloc(locator<Authusecases>()) ..add(LoginInitEvent())),
   BlocProvider<Registerbloc>(create:(context) => Registerbloc() ..add(RegisterInitEvent())),

];