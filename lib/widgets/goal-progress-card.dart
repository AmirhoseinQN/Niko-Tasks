import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:niko_tasks/models/goal.dart';
import 'package:sleek_circular_slider/sleek_circular_slider.dart';
import 'package:glassmorphism/glassmorphism.dart';

class GoalProgressBar extends StatelessWidget {
  final ProgressGaugeData pGD;
  const GoalProgressBar({super.key, required this.pGD});

  @override
  Widget build(BuildContext context) {
    return GlassmorphicContainer(
      height: 190,
      padding: EdgeInsets.only(top: 10, left: 10, right: 10),
      borderRadius: 24,
      blur: 15,
      border: 0,
      linearGradient: LinearGradient(
        colors: [
          Colors.green.withValues(alpha: 0.25),
          Colors.blue.withValues(alpha: 0.10),
        ],
      ),
      borderGradient: LinearGradient(
        colors: [
          Colors.white.withValues(alpha: 0.4),
          Colors.white.withValues(alpha: 0.05),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            children: [
              SizedBox(
                  width: 55,
                  child: SvgPicture.asset(
                    pGD.titleIconAddress!,
                    width: 40,
                    height: 40,
                  )
              ),
              SizedBox(
                height: 20,
                child: Text(
                  pGD.title,
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Nunito',
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                    fontSize: 15
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Expanded(
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: pGD.fields.map(
                (fieldData) {
                  return SubGoalProgressCard(
                    title: fieldData.fieldType.name,
                    value: fieldData.value,
                    target: fieldData.fieldTarget.value,
                    unit: fieldData.fieldTarget.unit,
                    icon: fieldData.iconAddress,
                  );
                }
              ).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class SubGoalProgressCard extends StatelessWidget {
  final String title;
  final dynamic value;
  final dynamic target;
  final String? unit;
  final String? icon;
  final List<Color>? colors;
  const SubGoalProgressCard({
    super.key,
    required this.title,
    required this.value,
    required this.target,
    this.unit,
    this.icon,
    this.colors
  });

  @override
  Widget build(BuildContext context) {
    final int percent = (value * 100 / target).round();
    return SizedBox(
      width: 130,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    icon!,
                    width: 25,
                    height: 25,
                  ),
                  SizedBox(width: 1),
                  Text(
                    title,
                    style: TextStyle(
                        fontFamily: 'Nunito',
                        color: Colors.white70,
                        fontWeight: FontWeight.w600,
                        fontSize: 13
                    ),
                  ),
                  Text(
                      ' ($percent%)',
                      style: TextStyle(
                          fontFamily: 'Nunito',
                          color: percent == 100 ? Color.fromARGB(255, 8, 179, 8) :
                            percent < 100 ? Color.fromARGB(
                                255, 0, 111, 255) : Color.fromARGB(
                                255, 211, 13, 255),
                          fontWeight: FontWeight.w600,
                          fontSize: 11.5
                      ),
                  ),
                ],
              ),
              SizedBox(height: 4),
              SleekCircularSlider(
                min: 0,
                max: target,
                initialValue: value.clamp(0, target).toDouble(),
                appearance: CircularSliderAppearance(
                  customColors: CustomSliderColors(
                    progressBarColors: colors ?? [Color.fromARGB(255, 8, 179, 8), Color.fromARGB(255, 0, 111, 255),],
                    trackColor: Colors.white30,
                    dotColor: Colors.transparent,
                  ),
                  animDurationMultiplier: 0.8,
                  size: 100
                ),
                innerWidget: (value) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${this.value.toStringAsFixed(0)}${unit ?? ''}',
                          style: TextStyle(
                              fontFamily: 'Huninn',
                              color: Colors.white70,
                              fontSize: 18,
                              fontWeight: FontWeight.bold
                          ),
                        ),
                        Text(
                          '/ ${target.toStringAsFixed(0)}${unit ?? ''}',
                          style: TextStyle(
                              fontFamily: 'Huninn',
                              color: Colors.white54,
                              fontSize: 12,
                              fontWeight: FontWeight.bold
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          )
        ],
      ),
    );
  }
}
