import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/loading_widget.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/state_widget.dart';
import 'package:yourbook/features/profile/data/models/update_user_interests_request.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_fill_account_widgets/profile_slider_indicator.dart';
import '../../../../../../core/localization/l10n.dart';
import '../../../../../../core/utils/functions/bottom_sheet.dart';
import '../../../../../auth/presentation/view/widgets/auth_top_bar.dart';
import '../../../manager/profile_cubit/profile_cubit.dart';
import 'profile_adding_new_interest.dart';
import 'profile_interest_item.dart';

class ChooseInterestsProfile extends StatelessWidget {
  const ChooseInterestsProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileCubit profileCubit = getProfileCubit(context);
    final locale = getL10n(context);
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);

    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) => _handleAuthStatesListener(context, state),
      builder: (context, state) {
        if (state is ProfileLoading) {
          return const LoadingWidget();
        } else if (state is ProfileGetInterestsSuccess) {
          if (state.response.interestsModelList != null &&
              state.response.interestsModelList!.isNotEmpty) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Page Slider Indicator
                  const SliderIndicatorProfile(),
                  //Title and sub-title:
                  AuthTopBar(
                    title: locale.chooseInterests,
                    subTitle: locale.connectWithFriends,
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  // Interests List
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: List.generate(
                      state.response.interestsModelList!.length,
                      (index) => InterestItemProfile(
                        index: index,
                        label: state.response.interestsModelList![index].title!,
                      ),
                    ),
                  ),

                  //Add New Interest

                  InkWell(
                    onTap: () => showBottomSheetCustom(
                        context: context,
                        child: const AddingNewInterestProfile()),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Row(
                        children: [
                          Icon(
                            Icons.add_circle_outline_outlined,
                            color: theme.colorScheme.secondary,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            locale.addNewInterest,
                            style: theme.textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Controllers Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ElevatedBtn(
                        title: locale.next,
                        width: size.width * 0.4,
                        onTap: () => nextBtnOnTap(context),
                      ),
                      ElevatedBtn(
                        title: locale.skip,
                        width: size.width * 0.4,
                        isFilled: false,
                        onTap: () {
                          profileCubit.pageController.nextPage(
                              duration: const Duration(milliseconds: 200),
                              curve: Curves.bounceIn);
                          profileCubit.getTopAccounts();
                        },
                      ),
                    ],
                  ),
                ],
              ),
            );
          } else {
            return StateWidget(
              title: locale.noDataYet,
              btnLabel: locale.tryAgain,
              onTaP: () => profileCubit.getAllInterests(),
            );
          }
        }
        return StateWidget(
          title: locale.noDataYet,
          btnLabel: locale.tryAgain,
          onTaP: () => profileCubit.getAllInterests(),
        );
      },
    );
  }

  void _handleAuthStatesListener(BuildContext context, ProfileState state) {
    final ProfileCubit profileCubit = getProfileCubit(context);

    if (state is ProfileUpdateUserInterestsSuccess) {
      profileCubit.pageController.nextPage(
          duration: const Duration(milliseconds: 200), curve: Curves.bounceIn);
      profileCubit.getTopAccounts();
    }
  }

  nextBtnOnTap(context) {
    final ProfileCubit profileCubit = getProfileCubit(context);

    List<int> userInterestsIndexes = profileCubit.userInterestsIndexes;
    if (userInterestsIndexes.isNotEmpty) {
      profileCubit.updateUserInterests(
        updateUserInterestsRequest:
            UpdateUserInterestsRequest(interests: userInterestsIndexes),
      );
    } else {
      profileCubit.pageController.nextPage(
          duration: const Duration(milliseconds: 200), curve: Curves.bounceIn);
      profileCubit.getTopAccounts();
    }
  }
}
