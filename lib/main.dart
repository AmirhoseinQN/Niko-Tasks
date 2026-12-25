import 'package:flutter/material.dart';
import 'package:niko_tasks/pages/home_page.dart';

import 'data/data.dart';

void main(){
  final goalRepository = initiate();

  runApp(NikoTaskApp(goalRepository: goalRepository));
}

class NikoTaskApp extends StatelessWidget {
  final GoalRepository goalRepository;
  const NikoTaskApp({super.key, required this.goalRepository});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        fontFamily: 'Nunito',
        fontFamilyFallback: const ['Vazirmatn'],
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        Widget page;
        switch (settings.name){
          case '/':
            page = HomePage(goalRepository: goalRepository);
            break;
          default:
            page = HomePage(goalRepository: goalRepository);
        }

        return PageRouteBuilder(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionDuration: const Duration(microseconds: 300),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final tween = Tween<Offset>(begin: Offset(1, 0), end: Offset.zero)
              .chain(CurveTween(curve: Curves.easeOutBack));
              return SlideTransition(
                position: animation.drive(tween),
                child: child
              );
          },
          );
      },
    );
  }
}