
import 'package:foodgo/Models/R_Model.dart';


abstract class SearchState {}


class SearchInitialState extends SearchState {}

class SearchLoadingState extends SearchState {}

class SearchErrorState extends SearchState {}

class SearchSuccesState extends SearchState {
  final List<Product> data;

  SearchSuccesState({required this.data});
}