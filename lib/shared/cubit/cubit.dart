import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qwe/shared/cubit/states.dart';
import 'package:qwe/theme_manger/theme_manger.dart';
import 'package:sqflite/sqflite.dart';

import '../../pages/archived_tasks/archived_task_screen.dart';
import '../../pages/done_tasks/done_task_screen.dart';
import '../../pages/tasks/tasks_screen.dart';


class AppCubit extends Cubit<AppStates>{
  AppCubit() : super(AppInitialState());
  late Database database;

  static AppCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;
  List <Map> newTasks =[];
  List <Map> doneTasks =[];
  List <Map> archivedTasks =[];
  List<Widget> screens = [
    NewTasksScreen(),
    DoneTaskScreen(),
    ArchivedTaskScreen()
  ];
  List<String> titles = ['Tasks', 'Done Tasks', 'Archived Tasks'];
  void changeIndex(int index){
    currentIndex=index;
    emit(AppChangeNavBarState());
  }
  Future<void> createDatabase()  async {

    openDatabase("tasks4.db", version: 1,
        onCreate: (database , version)  {
          print("database created");
           database.execute(
              'CREATE TABLE Tasks(id INTEGER PRIMARY KEY,tittle TEXT, time TEXT, date TEXT, statue TEXT)').then(
                  (value){
                print("table created successfully");
              }).catchError((error){
            print("the error when creating table is ${error.toString()}");});

        },
        onOpen: (database){
          getDataFromDatabase(database);

        }
    ).then((value){
      database =value;
      emit(AppCreateDatabaseState());
    });

  }

   insertToDatabase({
    required String tittle,
    required String time,
    required String date
  }) async {
    await database.transaction((txn){
      txn.rawInsert(
        'INSERT INTO Tasks(tittle,time,date,statue) VALUES("$tittle","$time","$date","new")',
        //["Mohammed","mohammed@gmail.com",'01299897666']
      ).then((value){
        print("$value inserted successfully ");
        emit(AppInsertToDatabaseState());
        getDataFromDatabase(database);
      })
          .catchError((error){
        print("insert error is ${error.toString()}");});
      return Future<Null>.value(null);
    }).then((value){


    });

  }
 void getDataFromDatabase(database) {
   newTasks.clear();
   doneTasks.clear();
   archivedTasks.clear();
      database.rawQuery("SELECT * FROM Tasks").then((value){
        emit(AppGetDatabaseState());

        value.forEach((element){
          if(element['statue'] == 'new')
            newTasks.add(element);
          else if(element['statue'] == 'done')
            doneTasks.add(element);
          else archivedTasks.add(element);

        });

      }).
      catchError((error){
        print("error when get data from Database $error");});;

  }
    void updateDatabase({required String statue, required int id})async{
     await database.rawUpdate(
        'UPDATE Tasks SET statue = ? WHERE id = ?',
        ['$statue', id]
     ).then((value){
       print(value);
       getDataFromDatabase(database);

       emit(AppUpdateDatabaseState());
     });




  }
  void deleteDatabase({ required int id})async{
    await database.rawDelete(
        'DELETE from Tasks WHERE id = ?',
        [ id]
    ).then((value){
      print(value);
      getDataFromDatabase(database);

      emit(AppDeleteDatabaseState());
    });




  }
  bool isBottomSheetShown = false;
  late Icon fabIcon;
  void changeBottomSheet({
    required bool isShow,
    required Icon icon
}){
    isBottomSheetShown = isShow;
    fabIcon = icon;
    emit(AppChangeBottomSheetState());
  }
  bool isDarkMode = false;
  bool changeMode(){

    isDarkMode=!isDarkMode;
    emit(AppChangeModeState());

    return isDarkMode;


  }

}