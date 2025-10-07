import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Simple states
abstract class TestStates {}
class TestInitialState extends TestStates {}
class TestChangeModeState extends TestStates {}

// Simple cubit
class TestCubit extends Cubit<TestStates> {
  TestCubit() : super(TestInitialState());

  bool isDarkMode = false;

  void changeMode() {
    isDarkMode = !isDarkMode;
    print('🎯 Cubit: isDarkMode changed to $isDarkMode');
    emit(TestChangeModeState());
  }
}

// Test app
class TestApp extends StatelessWidget {
  const TestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TestCubit(),
      child: const _TestAppContent(),
    );
  }
}

class _TestAppContent extends StatelessWidget {
  const _TestAppContent();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TestCubit, TestStates>(
      builder: (context, state) {
        final cubit = context.read<TestCubit>();
        print('🎯 App rebuilding with dark mode: ${cubit.isDarkMode}');

        return MaterialApp(
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: cubit.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: Scaffold(
            appBar: AppBar(
              title: Text('Theme Test - ${cubit.isDarkMode ? 'Dark' : 'Light'}'),
              backgroundColor: cubit.isDarkMode ? Colors.black : Colors.blue,
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Current Theme: ${cubit.isDarkMode ? 'DARK' : 'LIGHT'}',
                    style: TextStyle(
                      fontSize: 24,
                      color: cubit.isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      cubit.changeMode();
                    },
                    child: Text('Toggle Theme'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}