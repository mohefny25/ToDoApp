import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qwe/shared/components/components.dart';
import 'package:qwe/shared/cubit/cubit.dart';
import 'package:qwe/shared/cubit/states.dart';

class DoneTaskScreen extends StatelessWidget {
  const DoneTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        return taskBuilder(AppCubit.get(context).doneTasks, "No done Tasks yet");
      },
    );
  }
}
