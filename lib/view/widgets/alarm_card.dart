import 'package:clock_app2/model/alarm_info.dart';
import 'package:clock_app2/view/widgets/time_format.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../controllers/alarm_controller.dart';
import '../../utils/theme/custom_colors.dart';

class AlarmCard extends StatelessWidget {
  final AlarmInfo alarmInfo;

  const AlarmCard({super.key, required this.alarmInfo});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsetsDirectional.only(bottom: 32, end: 20),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: GradientTemplate
                .gradientTemplate[alarmInfo.gradientColors]
                .colors
                .last
                .withOpacity(0.4),
            blurRadius: 8,
            spreadRadius: 2,
            offset: const Offset(4, 4),
          ),
        ],
        gradient: LinearGradient(
          colors: GradientTemplate
              .gradientTemplate[alarmInfo.gradientColors]
              .colors,
          begin: AlignmentDirectional.centerStart,
          end: AlignmentDirectional.centerEnd,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.label, color: Colors.white, size: 24),
              SizedBox(width: 8),
              Text(
                alarmInfo.title,
                style: const TextStyle(color: Colors.white),
              ),
              const Spacer(),
              Switch(
                value: alarmInfo.isRepeating,
                onChanged: (value) {},
                activeThumbColor: Colors.white,
              ),
            ],
          ),
          const Text('Mon-Fri', style: TextStyle(color: Colors.white)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TimeFormat(
                dateTime: DateFormat.jm()
                    .format(alarmInfo.alarmDataTime)
                    .toString(),
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
              GestureDetector(
                onTap: () {
                  // controller.deleteAlarm(alarmInfo.id!);
                },
                child: Icon(
                  Icons.delete_forever,
                  color: Colors.white,
                  size: 30,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
