import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:niko_tasks/models/goal_progress_card_theme.dart';
import 'package:niko_tasks/models/models.dart';
import 'package:sleek_circular_slider/sleek_circular_slider.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:niko_tasks/utils/ui.dart';

class GoalProgressBar extends StatelessWidget {
  final ProgressGaugeData pGD;
  final GoalProgressCardTheme theme;
  const GoalProgressBar({super.key, required this.pGD, required this.theme});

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
          theme.cardGradientStart,
          theme.cardGradientEnd,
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
                    '${theme.iconsFolder}${theme.mainIcon}',
                    width: 40,
                    height: 40,
                    colorFilter: ColorFilter.mode(theme.mainIconColor, BlendMode.srcIn),
                  )
              ),
              SizedBox(
                height: 20,
                child: Text(
                  pGD.title,
                  style: TextStyle(
                    color: theme.title,
                    fontFamily: 'Nunito',
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                    fontSize: 16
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
                  final FieldWidgetTheme? fieldTheme = theme.fieldsTheme[fieldData.fieldTarget.fieldId];
                  return SubGoalProgressCard(
                    title: fieldData.fieldType.name,
                    value: fieldData.value,
                    target: fieldData.fieldTarget.value,
                    dataType : fieldData.fieldType.dataType,
                    unit: fieldData.fieldTarget.unit,
                    icon: '${theme.iconsFolder}${fieldTheme?.icon ?? theme.mainIcon}',
                    iconColor: fieldTheme?.iconColor,
                    colors: fieldTheme?.gradients ?? [theme.secondaryCardGradientStart, theme.secondaryCardGradientEnd],
                    titleColor: fieldTheme?.title ?? theme.title,
                    offChartColor: theme.offChart,
                    valueColor: fieldTheme?.value ?? theme.title,
                    targetColor: fieldTheme?.target ?? theme.title,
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
  final DataType dataType;
  final String? unit;
  final String? icon;
  final List<Color>? colors;
  final Color? iconColor;
  final Color titleColor;
  final Color offChartColor;
  final Color valueColor;
  final Color targetColor;
  const SubGoalProgressCard({
    super.key,
    required this.title,
    required this.value,
    required this.dataType,
    required this.target,
    required this.titleColor,
    required this.offChartColor,
    required this.valueColor,
    required this.targetColor,
    this.iconColor,
    this.unit,
    this.icon,
    this.colors,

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
                    colorFilter: iconColor != null
                        ? ColorFilter.mode(iconColor!, BlendMode.srcIn)
                        : null),
                  SizedBox(width: 1),
                  Text(
                    title,
                    style: TextStyle(
                        fontFamily: 'Nunito',
                        color: titleColor,
                        fontWeight: FontWeight.w600,
                        fontSize: 13
                    ),
                  ),
                  Text(
                      ' ($percent%)',
                      style: TextStyle(
                          fontFamily: 'Nunito',
                          color: percent <= 100 ? colors?.colorAt((100 - percent).toDouble()) : offChartColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 11.5
                      ),
                  ),
                ],
              ),
              SizedBox(height: 4),
              SleekCircularSlider(
                min: 0,
                max: target.toDouble(),
                initialValue: value.clamp(0, target).toDouble(),
                appearance: CircularSliderAppearance(
                  customColors: CustomSliderColors(
                    progressBarColors: colors,
                    trackColor: Colors.white30,
                    dotColor: Colors.transparent,
                  ),
                  animDurationMultiplier: 0.8,
                  size: 100
                ),
                innerWidget: (value) {
                  return Center(
                    child: SizedBox(
                      width: 60,
                      height: 60,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${dataType == DataType.int ? this.value.toStringAsFixed(0) : this.value.toStringAsFixed(1)} ${unit ?? ''}',
                              style: TextStyle(
                                  fontFamily: 'Huninn',
                                  color: valueColor,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold
                              ),
                            ),
                            Text(
                              '/ ${dataType == DataType.int ? target.toStringAsFixed(0) : target.toStringAsFixed(1)} ${unit ?? ''}',
                              style: TextStyle(
                                  fontFamily: 'Huninn',
                                  color: targetColor,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold
                              ),
                            ),
                          ],
                        ),
                      ),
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
