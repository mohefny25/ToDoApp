import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qwe/shared/bloc_observer.dart';
import 'package:qwe/theme_test.dart';
import 'my_app.dart';



void main() {

  Bloc.observer = MyBlocObserver();
  runApp(MyApp());
}

