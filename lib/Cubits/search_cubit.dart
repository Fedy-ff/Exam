import 'dart:convert';


import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foodgo/Cubits/search_state.dart';
import 'package:foodgo/Models/R_Model.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitialState());

  Future<void> searchResturant(String input) async {
    try {
      emit(SearchLoadingState());
      final result = await rootBundle.loadString('assets/mock/mock_data.json');

      final temp = json.decode(result);
  
      final RModel data=RModel.fromJson(temp);

      Set<Product> searchItems ={};

      for (var i = 0; i < data.products.length; i++) {
        if(data.products[i].name.toLowerCase().contains(input.toLowerCase())){
         searchItems.add(data.products[i]);
        }
      }
   emit(SearchSuccesState(data: searchItems.toList()));
    } catch (e) {
      emit(SearchErrorState());
    }
  }
}
