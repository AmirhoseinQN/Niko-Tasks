import 'package:flutter/material.dart';

class DateCard extends StatelessWidget {
  final String jalaliDate;
  final String gregDate;
  final String weekDay;
  final double scale;
  const DateCard({
    super.key,
    required this.jalaliDate,
    required this.gregDate,
    required this.weekDay,
    this.scale = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 24, 24, 24),
        borderRadius: BorderRadius.circular(20 * scale),
        border: Border.all(color: Color.fromARGB(255, 53, 53, 53), width: 2),
      ),
      width: 120 * scale,
      height: 120 * scale,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            weekDay,
            textDirection: TextDirection.rtl,
            style: TextStyle(
                color: Colors.grey.shade500,
                fontFamily: 'Estedad',
                fontSize: 15 * scale
            ),
          ),
          Text(
            toPersianDigits(jalaliDate),
            textDirection: TextDirection.rtl,
            style: TextStyle(
                color: Colors.grey.shade200,
                fontFamily: 'Estedad',
                fontSize: 20 * scale
            ),
          ),
          Text(
            gregDate,
            textDirection: TextDirection.ltr,
            style: TextStyle(
                color: Colors.grey.shade500,
                fontFamily: 'Estedad',
                fontSize: 13 * scale
            ),
          ),
        ],
      ),
    );
  }
}

String toPersianDigits(String input) {
  const english = '0123456789';
  const persian = '۰۱۲۳۴۵۶۷۸۹';

  return input.replaceAllMapped(
    RegExp(r'[0-9]'),
        (match) => persian[english.indexOf(match[0]!)],
  );
}