import 'package:clock_app2/providers/home_page_view_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../controllers/home_page_controller.dart';
import '../../model/static_data.dart';
import '../widgets/custom_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Row(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ...List.generate(
                  menuItems.length,
                  (index) =>
                      CustomButton(menuInfo: menuItems[index], index: index),
                ),
              ],
            ),
            VerticalDivider(
              color: Colors.white.withValues(alpha: 0.2),
              width: 1,
            ),
            Expanded(
              child: Consumer(
                builder: (context, ref, child) {
                  final pagepro = ref.watch(pageStateProvider);
                  return PageView.builder(
                    // scrollDirection: Axis.vertical,
                    // onPageChanged: (value) {
                    //   ref.read(pageStateProvider.notifier).state = value;
                    // },
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: pages.length,
                    itemBuilder: (context, index) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                      child: pages[pagepro],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
