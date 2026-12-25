import 'package:flutter/material.dart';
import 'package:niko_tasks/data/data.dart';
import 'package:niko_tasks/widgets/goal_progress_card.dart';

class HomePage extends StatelessWidget {
  final GoalRepository goalRepository;
  const HomePage({super.key, required this.goalRepository});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 18, 18, 18),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 50,
                child: Text(
                  'My Goals',
                  style: TextStyle(
                    fontFamily: 'Nunito',
                    color: Colors.white,
                    fontSize: 35,
                    fontWeight: FontWeight.bold
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                child: Column(
                  children: goalRepository.goals.map((goal) {
                    final pgd = goalRepository.getPGD(
                      goal.id,
                      DateTime.now(),
                      DateTime.now(),
                    );
                    if (pgd == null) return const SizedBox.shrink();
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: GoalProgressBar(pGD: pgd, theme: goal.progressCardTheme),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
