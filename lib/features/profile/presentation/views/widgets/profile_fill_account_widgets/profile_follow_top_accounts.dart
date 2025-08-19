import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/loading_widget.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/state_widget.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_fill_account_widgets/profile_top_account_item.dart';
import '../../../../../../core/localization/l10n.dart';
import '../../../../../auth/presentation/view/widgets/auth_top_bar.dart';
import '../../../manager/profile_cubit/profile_cubit.dart';
import 'profile_slider_indicator.dart';

class FollowTopAccountsProfile extends StatelessWidget {
  const FollowTopAccountsProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileCubit profileCubit = getProfileCubit(context);
    final size = MediaQuery.sizeOf(context);
    final locale = getL10n(context);
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        if (state is ProfileLoading) {
          return const LoadingWidget();
        }
        if (state is ProfileTopAccountsSuccess &&
            state.response.accounts != null &&
            state.response.accounts!.isNotEmpty) {
          return Flex(
            direction: Axis.vertical,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Page Slider Indicator
              const SliderIndicatorProfile(),
              //Title and sub-title:
              AuthTopBar(
                  title: locale.followTopAccount,
                  subTitle: locale.connectWithFriends),
              const SizedBox(height: 20),
              // Top Accounts List
              Expanded(
                child: ListView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: state.response.accounts!.length,
                  itemBuilder: (context, index) => Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TopAccountItemProfile(
                      account: state.response.accounts![index],
                    ),
                  ),
                ),
              ),
              //   Next Button
              Container(
                alignment: Alignment.center,
                padding: EdgeInsets.symmetric(vertical: size.height * 0.02),
                child: ElevatedBtn(
                  title: locale.next,
                  width: size.width * 0.4,
                  onTap: () => Navigator.pushNamedAndRemoveUntil(
                      context, kMainView, (route) => false),
                ),
              ),
            ],
          );
        }
        return StateWidget(
          title: locale.noDataYet,
          btnLabel: locale.tryAgain,
          onTaP: () => profileCubit.getTopAccounts(),
        );
      },
    );
  }
}
