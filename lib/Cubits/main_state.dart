
import 'package:flutter/material.dart';
import 'package:foodgo/Screens/Home_page_screen.dart';
import 'package:foodgo/Screens/Profil_screen.dart';

abstract class MainState {}

class MainIntialState extends MainState {
  int currentIndex;
  List<Widget> pages = [HomeScreen(), ProfileScreen()];
  MainIntialState({this.currentIndex = 0});
}
