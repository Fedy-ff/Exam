
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foodgo/Cubits/main_cubit.dart';
import 'package:foodgo/Cubits/main_state.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MainCubit, MainState>(
      builder: (context, state) {
        if (state is MainIntialState) {
          return Scaffold(
            body: state.pages[state.currentIndex],
            bottomNavigationBar: BottomNavigationBar(
              currentIndex: state.currentIndex,
              onTap: (value) {
                context.read<MainCubit>().changePage(value);
              },
              items: [
                BottomNavigationBarItem(
                  
                  icon: Icon(Icons.home),
                   label: '',
                   ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.favorite),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.shop),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person),
                  label: '',
                ),
              ],
            ),
          );
        } else {
          return SizedBox();
        }
      },
    );
  }
}
