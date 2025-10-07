import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qwe/shared/cubit/cubit.dart';
import 'package:qwe/shared/cubit/states.dart';

Widget defaultButton({double width = double.infinity,
  Color background = Colors.black,
  required VoidCallback function, //VoidCallback == final void Function
  required String text}) =>
    Container(
      width: width,
      color: background,
      child: MaterialButton(
        onPressed: function,
        child: Text(
          text,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
VoidCallback? onSubmit, validate, onChange, suffixPressed, onTap;

Widget defaultFormField({
  required TextEditingController controller,
  required TextInputType type,
  onSubmit, //VoidCallback == final void Function
  onChange,
  required validate,
  required String label,
  required Icon prefix,
  Icon? suffix,
  bool isPassword = false,
  suffixPressed,
  onTap,
  bool isClickable = true,
}) =>
    TextFormField(
      controller: controller,
      keyboardType: type,
      onFieldSubmitted: onSubmit,
      onChanged: onChange,
      validator: validate,
      obscureText: isPassword,
      onTap: onTap,
      enabled: isClickable,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: prefix,
        suffixIcon: suffix != null
            ? IconButton(onPressed: suffixPressed, icon: suffix)
            : null,
        border: const OutlineInputBorder(),
      ),
    );

Widget buildTaskItem(Map model,context) =>
    Dismissible(
      key: Key(model['id'].toString()),
      onDismissed: (direction){
        AppCubit.get(context).deleteDatabase(id: model["id"]);
      },
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
              children: [
                CircleAvatar(

                  radius: 40,
                  child: Text('${model['time']}'),
                ),
                const SizedBox(
                  width: 20,
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      ' ${model['tittle']}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${model['date']}',
                      style: const TextStyle(color: Colors.grey),
                    )
                  ],
                ),
                IconButton(
                  color: Colors.green,
                    onPressed: () {
                      AppCubit.get(context).updateDatabase(
                          statue: 'done', id:model["id"] );
                    },
                    icon: Icon(Icons.check_box)),
                IconButton(
                    onPressed: () {
                      AppCubit.get(context).updateDatabase(
                          statue: 'Archived', id:model["id"] );
                    },
                    icon: Icon(Icons.archive))


              ],
            )
          ,

      ),
    );
Widget taskBuilder(List<Map> tasks, String text)=>ConditionalBuilder(

  condition: tasks.isNotEmpty,
  builder: (BuildContext context)=>
      ListView.separated(
          itemBuilder: (context,index)=>buildTaskItem(
              tasks[index], context),
          separatorBuilder: (context,index)=>Divider(),
          itemCount: tasks.length),
  fallback: (BuildContext context)=>Center(child: Text(text)),
);
