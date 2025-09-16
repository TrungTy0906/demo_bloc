import 'package:bloc_app/data/demo_data.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<LoginRequest>((event, emit) {
      emit(Loading());
      if (event.userName == userData["email"] &&
          event.password == userData["password"]) {
        emit(Sucess());
      } else {
        emit(Error("Wrong email or password"));
      }
    });
  }
}
