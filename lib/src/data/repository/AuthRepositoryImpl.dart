import 'package:americlean_app/src/data/dataSource/remote/services/AuthService.dart';
import 'package:americlean_app/src/domain/models/AuthResponse.dart';
import 'package:americlean_app/src/domain/repository/AuthRepository.dart';
import 'package:americlean_app/src/domain/utils/Resource.dart';

class Authrepositoryimpl implements Authrepository{

    Authservice authservice = Authservice();

    Authrepositoryimpl(this.authservice)
  
  @override
  Future<Resource<AuthResponse>> login(String email, String password) {
    return authservice.login(email, password);
 
  }
}