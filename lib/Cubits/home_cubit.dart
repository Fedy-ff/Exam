import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foodgo/Cubits/home_state.dart';
import 'package:foodgo/Models/R_Model.dart';
class HomeCubit extends Cubit<HomeState> {
  HomeCubit():super(HomeErrorState()){
    getResturants();
  }
  Future<void>getResturants()async{
    try {
      final result =await rootBundle.loadString('assets/mock/mock_data.json');
   final temp=json.decode(result);
   final data =RModel.fromJson(temp);
   emit(HomeSuccessState(foods: data));
    } catch (e) {
      emit(HomeErrorState());
    }
  }
}