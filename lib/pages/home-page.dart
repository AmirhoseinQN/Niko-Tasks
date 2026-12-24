import 'package:flutter/material.dart';
import 'package:niko_tasks/data/data.dart';
import 'package:niko_tasks/widgets/date-card.dart';
import 'package:niko_tasks/widgets/goal-progress-card.dart';
import 'package:niko_tasks/data/data.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 18, 18, 18),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
              height: 150,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
              height: 500,
              child: Column(
                children: [
                  GoalProgressBar(pGD: rep.getPGD('0', DateTime.now(), DateTime.now(),'assets/icons/fitness.svg',{
                        '0' : 'assets/icons/calory.svg',
                        '1' : 'assets/icons/protein.svg',
                        '2' : 'assets/icons/fiber.svg'
                      })!),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

