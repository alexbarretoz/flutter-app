
import 'package:americlean_app/src/data/dataSource/remote/services/AuthService.dart';
import 'package:americlean_app/src/data/repository/AuthRepositoryImpl.dart';
import 'package:americlean_app/src/domain/repository/AuthRepository.dart';
import 'package:americlean_app/src/domain/useCases/auth/AuthUseCases.dart';
import 'package:americlean_app/src/domain/useCases/auth/LoginUseCase.dart';
import 'package:injectable/injectable.dart';

@module
abstract class Appmodule {

  @injectable
  Authservice get authService => Authservice();

  @injectable
  Authrepository get authRepository => Authrepositoryimpl(authService);


  @injectable
  Authusecases get authUseCases => Authusecases(
    
    login: Loginusecase(authRepository)
    
    );



}