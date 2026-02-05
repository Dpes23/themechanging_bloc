import 'package:bloc_cubit/cubits/theme_cubit.dart';
import 'package:bloc_cubit/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ThemeCubit(),
      child: BlocBuilder<ThemeCubit, ThemeData>(
        builder: (context, theme) {
          return MaterialApp(
            title: 'Flutter Theme Toggle',
            debugShowCheckedModeBanner: false,
            theme: theme,
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
