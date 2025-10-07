// lib/main.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qwe/layout/todo_app/todo_layout.dart';
import 'package:qwe/shared/cubit/cubit.dart';
import 'package:qwe/shared/cubit/states.dart';
import 'package:qwe/theme_manger/theme_manger.dart';


class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AppCubit(),
      child: BlocConsumer<AppCubit, AppStates>(
          listener: (BuildContext context, AppStates state) {},
          builder: (BuildContext context, AppStates state) {


            return MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: ThemeManger.lightTheme(context),
              darkTheme: ThemeManger.darkTheme(context),
              themeMode: //ThemeMode.system,
              AppCubit.get(context).isDarkMode?
              ThemeMode.dark : ThemeMode.light,
              home: TodoLayout(),
            );
          }),
    );
  }
}
