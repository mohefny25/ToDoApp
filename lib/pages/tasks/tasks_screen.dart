import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qwe/shared/cubit/cubit.dart';
import 'package:qwe/shared/cubit/states.dart';

import '../../shared/components/components.dart';





class NewTasksScreen extends StatelessWidget {
  const NewTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        return taskBuilder(AppCubit
            .get(context)
            .newTasks, "No new tasks added");
      },
    );
  }
}