import 'package:clock_app2/utils/constans/constans_string.dart';
import 'package:flutter/material.dart';

import '../../widgets/clock_view.dart';

class ClockPage extends StatelessWidget {
  const ClockPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flexible(
          flex: 1,
          fit: FlexFit.tight,
          child: Text(
            ConstanceString.clock,
            style: TextStyle(color: Colors.white, fontSize: 24),
          ),
        ),
        Flexible(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Obx(
              //       () =>TimeFormat(dateTime: controller.formattedTime.value,fontSize: 64,fontWeight: FontWeight.normal),
              // ),
              // Obx(
              //       () =>
              //       Text(
              //         controller.formattedDate.value,
              //         style: TextStyle(
              //             color: Colors.white, fontSize: 18),
              //       ),
              // ),
            ],
          ),
        ),
        Flexible(
          flex: 4,
          fit: FlexFit.tight,
          child: ClockView(size: MediaQuery.of(context).size.width / 2),
        ),
        Flexible(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                ConstanceString.timeZone,
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    const Icon(Icons.language, color: Colors.white),
                    SizedBox(width: 16),
                    Text(
                      "UTC controller.offsetSign controller.timeZoneString",
                      style: TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Divider(height: 1, color: Colors.white.withOpacity(0.2)),
      ],
    );
  }
}
