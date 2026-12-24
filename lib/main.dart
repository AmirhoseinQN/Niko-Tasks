import 'package:flutter/material.dart';
import 'package:niko_tasks/pages/home-page.dart';

void main(){
  runApp(const NikoTaskApp());
}

class NikoTaskApp extends StatelessWidget {
  const NikoTaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      onGenerateRoute: (settings) {
        Widget page;
        switch (settings.name){
          case '/':
            page = const HomePage();
            break;
          default:
            page = const HomePage();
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