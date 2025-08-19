import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/text_form_field_custom.dart';

class TestCommonWidgets extends StatelessWidget {
  TestCommonWidgets({super.key});
  final TextEditingController textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormFieldCustom(
              title: "Full Name",
              hintText: "Please enter your name",
              controller: textEditingController,
            ),
            const SizedBox(height: 20),
            ElevatedBtn(
              title: 'Next',
              onTap: () {},
              width: size.width * 0.4,
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedBtn(
                  title: 'Done',
                  onTap: () {},
                  width: size.width * 0.3,
                ),
                const SizedBox(width: 20),
                ElevatedBtn(
                  title: 'Cancel',
                  isFilled: false,
                  onTap: () {},
                  width: size.width * 0.3,
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedBtn(
              title: 'Next',
              isLoading: true,
              onTap: () {},
              width: size.width * 0.4,
            ),
            const SizedBox(height: 20),
            ElevatedBtn(
              title: 'Next',
              isFilled: false,
              isLoading: true,
              onTap: () {},
              width: size.width * 0.4,
            ),
          ],
        ),
      ),
    );
  }
}
