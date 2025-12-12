import 'package:bloc/bloc.dart';
import 'package:foodgo/Cubits/main_state.dart';


class MainCubit extends Cubit<MainState> {
  MainCubit() : super(MainIntialState());

  void changePage(int index){
    emit(MainIntialState(currentIndex: index));
  }
}
