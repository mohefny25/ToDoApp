import 'package:flutter/material.dart';

class ThemeManger{
  ThemeManger._();
  static final ThemeManger _instance = ThemeManger._();
  static ThemeManger get instance =>_instance;
  static ThemeData darkTheme(context)=>ThemeData(
    primaryColor: Colors.red,
    colorScheme:  ColorScheme.dark().copyWith(primary: Colors.red),
    elevatedButtonTheme:  ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize:Size(200, 80),
        disabledBackgroundColor: Colors.grey,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      )
    ),
    inputDecorationTheme: InputDecorationTheme(

border: OutlineInputBorder(
  borderSide: BorderSide(color: Colors.yellowAccent),
  borderRadius: BorderRadius.circular(20),
)
    )
  );
  static ThemeData lightTheme(context)=>ThemeData(
      primaryColor: Colors.green,
      colorScheme:  ColorScheme.light().copyWith(primary: Colors.green),
      elevatedButtonTheme:  ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize:Size(200, 80),
            disabledBackgroundColor: Colors.grey,
            backgroundColor: Colors.blue,
            foregroundColor: Colors.black,
          )
      ),
      inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.yellowAccent),
            borderRadius: BorderRadius.circular(20),
          )
      )
  );
}