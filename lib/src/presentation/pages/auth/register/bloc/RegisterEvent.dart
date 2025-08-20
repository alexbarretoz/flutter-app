import 'package:americlean_app/src/presentation/utils/BlocFormItem.dart';

abstract class RegisterEvent {}

class RegisterInitEvent extends RegisterEvent {}


class NameChanged extends RegisterInitEvent{
  final Blocformitem name;
  NameChanged({ required this.name});


}


class LastnameChanged extends RegisterInitEvent{
  final Blocformitem lastname;
  LastnameChanged({ required this.lastname});
}

class EmailChanged extends RegisterInitEvent{
  final Blocformitem email;
  EmailChanged({ required this.email});
}


class PhoneChanged extends RegisterInitEvent{
  final Blocformitem phone;
  PhoneChanged({ required this.phone});
}

class PasswordChanged extends RegisterInitEvent{
  final Blocformitem password;
  PasswordChanged({ required this.password});
}

class ConfirmPasswordChanged extends RegisterInitEvent{
  final Blocformitem confirmPassword;
  ConfirmPasswordChanged({ required this.confirmPassword});
}


class FormSubmit extends RegisterEvent {}
class FormReset extends RegisterEvent {}