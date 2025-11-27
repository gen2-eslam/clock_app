import 'package:clock_app2/model/menu_info.dart';
import 'package:clock_app2/providers/home_page_view_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../utils/theme/custom_colors.dart';

class CustomButton extends ConsumerWidget {
  MenuInfo menuInfo;
  int index;

  CustomButton({super.key, required this.menuInfo, required this.index});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialButton(
      onPressed: () {
        ref.read(pageStateProvider.notifier).state = index;
      },
      color: ref.watch(pageStateProvider) == index
          ? CustomColors.menuBackgroundColor
          : Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusDirectional.only(
          topEnd: const Radius.circular(30),
          bottomEnd: const Radius.circular(30),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          Image.asset(
            menuInfo.imageSource,
            width: MediaQuery.of(context).size.width / 10,
            scale: 1.5,
          ),
          SizedBox(height: 5),
          Text(
            menuInfo.title,
            style: const TextStyle(
              color: CustomColors.primaryTextColor,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
