import 'package:flutter/material.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/view_body.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import '../../../../core/constants/assets/assets_images.dart';
import '../../../auth/presentation/view/widgets/auth_app_bar.dart';

class AccountSetup extends StatefulWidget {
  const AccountSetup({super.key});

  @override
  State<AccountSetup> createState() => _AccountSetupState();
}

class _AccountSetupState extends State<AccountSetup> {
  @override
  void initState() {
    getProfileCubit(context).reSetProfileCubitData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final ProfileCubit profileCubit = getProfileCubit(context);
    List<Widget> slides = profileCubit.getSlides();
    return Scaffold(
      appBar: AppBarAuth(
        centerTitle: true,
        title: Image(
          image: const AssetImage(AssetsImages.appLogo),
          fit: BoxFit.scaleDown,
          height: size.height * 0.05,
        ),
      ),
      body: ViewBody(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                scrollDirection: Axis.horizontal,
                controller: profileCubit.pageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (value) {
                  profileCubit.currentPageIndex = value;
                },
                itemCount: slides.length,
                itemBuilder: (_, index) => slides[index],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
