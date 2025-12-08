import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'blocs/theme/theme_bloc.dart';
import 'blocs/theme/theme_event.dart';
import 'blocs/theme/theme_state.dart';
import 'router/app_router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ThemeBloc()..add(const LoadTheme()),
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          final theme = themeState.currentTheme;
          
          return MaterialApp.router(
            title: 'NSmart Dashboard',
            debugShowCheckedModeBanner: false,
            routerConfig: appRouter,
            theme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(
                seedColor: theme.mediumPurple,
                brightness: theme.isDark ? Brightness.dark : Brightness.light,
              ),
              scaffoldBackgroundColor: theme.isDark 
                  ? Colors.black 
                  : const Color(0xFFF5F7FA),
            ),
          );
        },
      ),
    );
  }
}