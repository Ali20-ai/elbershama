
import 'package:el_bershama/core/data_Source/data_source.dart';
import 'package:el_bershama/features/auth/cubit/home/state_manger.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<StateManger> {
  FirebaseDataSource firebaseDataSource = FirebaseDataSource();
  HomeCubit() : super(LoginIntitalStates());


Future<void> tologin(
  {required String email,
  required String password,
})async {
   
  emit(LoginLoadingStates());

  try {

    await firebaseDataSource.login( email, password);

    emit(LoginSuccessStates(''));

  } catch (e) {

    emit(LoginErrorStates(e.toString()));

  }
}

Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(SignUpLoadingStates());

    try {
      await firebaseDataSource.signUp(email, password, name);
      emit(SignUpSuccessStates(''));
    } catch (e) {
      emit(SignUpErrorStates(e.toString()));
    }
  }

}