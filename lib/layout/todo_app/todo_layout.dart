import 'dart:core';
import 'dart:ffi';

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:sqflite/sqflite.dart';
import '../../shared/components/components.dart';
import '../../shared/cubit/cubit.dart';
import '../../shared/cubit/states.dart';
//import 'dart:nativewrappers/_internal/vm/lib/core_patch.dart';

//1-create database
//2-create table
//3-open database
//4-insert to database
//5-get from database
//6-update in database
//7-delete from database

class TodoLayout extends StatelessWidget {

  var scaffoldKey = GlobalKey<ScaffoldState>();
  var formKey = GlobalKey<FormState>();

  var tittleController = TextEditingController();
  var timeController = TextEditingController();
  var dateController = TextEditingController();

  //createDatabase2();

  @override
  Widget build(BuildContext context) {

    return BlocConsumer<AppCubit, AppStates>(
      listener: (BuildContext context,AppStates state) {},
      builder: (BuildContext context,AppStates state) {
        AppCubit cubit = AppCubit.get(context);


        return Scaffold(
          key: scaffoldKey,
          appBar: AppBar(

            title:
            Row(
              children: [
                Text(cubit.titles[cubit.currentIndex]),
                IconButton(
                    onPressed: (){

                    cubit.changeMode();
                    },
                    icon: cubit.isDarkMode?
                    Icon(Icons.light_mode_sharp)
                        :Icon(Icons.dark_mode) ),

              ],
            ),
            centerTitle: true,
          ),
          body: ConditionalBuilder(
            condition: state is! AppGetDatabaseLoadingState ,
            builder: (context) =>
            cubit.screens[cubit.currentIndex],
            fallback: (context) =>
            const Center(child: CircularProgressIndicator()),
          ),
          floatingActionButton: FloatingActionButton(
            elevation: 15,
            onPressed: () {

              if(cubit.isBottomSheetShown){
                if(formKey.currentState!.validate()){
                  cubit.insertToDatabase(
                      tittle: tittleController.text,
                      date: dateController.text,
                      time: timeController.text
                  ).then((value){
                   // cubit.getDataFromDatabase(cubit.database);
                    Navigator.pop(context);
                    cubit.changeBottomSheet(
                        isShow: false,
                        icon: Icon(Icons.edit));



                  });

                }
              } else
              {

                cubit.changeBottomSheet(
                    isShow: true,
                    icon: Icon(Icons.add))

                ;

                scaffoldKey.currentState?.showBottomSheet((context)=>
                    Container(
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Form(
                          key: formKey,
                          child: Column(
                            spacing: 15,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              defaultFormField(
                                  controller: tittleController,
                                  type: TextInputType.text,
                                  validate: (value){
                                    if(value.isEmpty){
                                      return "tittle must not be empty";
                                    } return null;

                                  },
                                  label: "Task Tittle",
                                  prefix: Icon(Icons.title)),
                              defaultFormField(
                                  onTap: (){
                                    showTimePicker(
                                        context: context,
                                        initialTime: TimeOfDay.now()).then(
                                            (value){

                                          if(value!=null){
                                            timeController.text=value.format(context);
                                            print(value.format(context));
                                          }

                                        });
                                  },
                                  controller: timeController,
                                  type: TextInputType.datetime,
                                  validate: (value){
                                    if(value.isEmpty){
                                      return "time must not be empty";
                                    } return null;
                                  },
                                  label: "Task Time",
                                  prefix: Icon(Icons.watch_later_outlined)),
                              defaultFormField(

                                  onTap: (){
                                    showDatePicker(
                                        context: context,
                                        firstDate: DateTime.now(),
                                        lastDate: DateTime.parse('2025-12-31')).
                                    then((value){
                                      if(value!=null) {
                                        dateController.text = DateFormat.yMMMd().format(value);
                                        print(DateFormat.yMMMd().format(value));
                                      }
                                    });


                                  },
                                  controller: dateController,
                                  type: TextInputType.datetime,
                                  validate: (value){
                                    if(value.isEmpty){
                                      return "date must not be empty";
                                    } return null;
                                  },
                                  label: "Task Date",
                                  prefix: Icon(Icons.calendar_today))
                            ],
                          ),
                        ),
                      ),
                    ),
                ).closed.then((value){
                  cubit.changeBottomSheet(
                      isShow: false,
                      icon: Icon(Icons.edit));
                });

              }
            },
            child: cubit.isBottomSheetShown
                ? cubit.fabIcon =  Icon(Icons.add)
                : cubit.fabIcon =  Icon(Icons.edit),

          ),
          bottomNavigationBar: BottomNavigationBar(
            showSelectedLabels: true,
            currentIndex: cubit.currentIndex,
            type: BottomNavigationBarType.fixed,
            onTap: (index) {
              cubit.changeIndex(index);
              cubit.changeIndex(index);
            },
            items: const [
              BottomNavigationBarItem(
                  activeIcon: Icon(Icons.account_circle),
                  icon: Icon(Icons.menu),
                  label: "Tasks"),
              BottomNavigationBarItem(
                  activeIcon: Icon(Icons.account_circle),
                  icon: Icon(Icons.check),
                  label: "Done"),
              BottomNavigationBarItem(
                  activeIcon: Icon(Icons.account_circle),
                  icon: Icon(Icons.archive),
                  label: "Archived"),
            ],
          ),
        );
      },
    );
  }

  // Future <String>  getName() async{

}

