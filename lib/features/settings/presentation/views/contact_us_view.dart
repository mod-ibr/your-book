import 'package:flutter/material.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/app_bar_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/bottom_sheet_field.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/text_form_field_custom.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';

class ConatctUsView extends StatefulWidget {
  const ConatctUsView({super.key});

  @override
  State<ConatctUsView> createState() => _ConatctUsViewState();
}

class _ConatctUsViewState extends State<ConatctUsView> {
  bool _isTermsChecked = false;

  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController msgController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = getL10n(context);

    return Scaffold(
      appBar: AppBarCustom(
        title: locale.contact_us,
        centerTitle: true,
        automaticallyImplyLeading: true,
      ),
      body: ViewBody(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormFieldCustom(
                  title: locale.fullName,
                  hintText: locale.pleaseEnterName,
                  controller: fullNameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return locale.pleaseEnterName;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                TextFormFieldCustom(
                  title: locale.emailAddress,
                  hintText: locale.pleaseEnterEmail,
                  controller: fullNameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return locale.pleaseEnterEmail;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                // Country Field
                BottomSheetField(
                  title: locale.reason_for_contact,
                  hint: locale.please_choose_reason,
                  data: "",
                  onTap: () {},
                ),
                const SizedBox(height: 15),
                TextFormFieldCustom(
                  maxLines: 3,
                  title: locale.message,
                  hintText: locale.typeYourMessage,
                  controller: fullNameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return locale.pleaseEnterEmail;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    Checkbox(
                      value: _isTermsChecked,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: theme.colorScheme.primary),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            _isTermsChecked = value;
                          });
                        }
                      },
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: RichText(
                        text: TextSpan(
                          text: "${locale.accept} ",
                          style: TextStyle(color: theme.colorScheme.onTertiary),
                          children: [
                            TextSpan(
                              text: locale.termsOfService,
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: theme.colorScheme.primary,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                            TextSpan(text: " ${locale.and} "),
                            TextSpan(
                              text: locale.privacyPolicy,
                              style: theme.textTheme.titleSmall?.copyWith(
                                color: theme.colorScheme.primary,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Container(
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: ElevatedBtn(
                    title: locale.submit,
                    onTap: () {},
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
