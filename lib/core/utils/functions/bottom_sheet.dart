import 'package:flutter/material.dart';

void showBottomSheetCustom({
  required BuildContext context,
  required Widget child,
  bool isDismissible = true,
}) {
  final theme = Theme.of(context);
  final size = MediaQuery.sizeOf(context);
  showModalBottomSheet(
    clipBehavior: Clip.antiAliasWithSaveLayer,
    backgroundColor: theme.colorScheme.onPrimary,
    isDismissible: isDismissible,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(10),
        topRight: Radius.circular(10),
      ),
    ),
    context: context,
    builder: (builder) {
      return Padding(
        padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: size.width * 0.04,
            right: size.width * 0.04),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(80),
                    border:
                        Border.all(color: theme.colorScheme.primary, width: 2),
                  ),
                  width: MediaQuery.sizeOf(context).width * 0.3,
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.sizeOf(context).width * 0.1),
                child: child,
              ),
            ],
          ),
        ),
      );
    },
  );
}
