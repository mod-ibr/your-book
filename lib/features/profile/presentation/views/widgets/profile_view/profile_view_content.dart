import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/elevated_btn.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/error_custom_widget.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/core/utils/functions/failure_mapper.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:yourbook/features/profile/presentation/views/widgets/profile_view/profile_numbers_container.dart';
import '../../../../../../core/localization/l10n.dart';

class ProfileViewContent extends StatelessWidget {
  const ProfileViewContent({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final theme = Theme.of(context);
    final locale = getL10n(context);
    final ProfileCubit profileCubit = getProfileCubit(context);

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              if (state is ProfileGetGeneralInfoLoading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is ProfileFailure) {
                String errorMessage =
                    mapFailureToMessage(state.failure!, context);

                return ErrorCustomWidget(
                  title: locale.error,
                  error: errorMessage,
                  showImage: false,
                );
              }

              return (profileCubit.userGeneralInfo == null)
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : Column(
                      children: [
                        // Name And Location
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              profileCubit
                                      .userGeneralInfo!.userGeneralInfo!.name ??
                                  "No provided Name",
                              style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: theme.colorScheme.onSecondary),
                            ),
                            SizedBox(width: size.width * 0.04),
                            InkWell(
                              onTap: () {
                                debugPrint("Change your Location");
                              },
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  SvgPicture.asset(AssetsIcons.location),
                                  Text(
                                    profileCubit.userGeneralInfo!
                                            .userGeneralInfo!.countryName ??
                                        " ",
                                    style: theme.textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: theme.colorScheme.onSecondary),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        // // Bio
                        // Text(
                        //   userGeneralInfo.bio ?? "",
                        //   textAlign: TextAlign.center,
                        //   style: theme.textTheme.titleMedium?.copyWith(
                        //       fontWeight: FontWeight.w600, color: theme.colorScheme.surface),
                        // ),

                        const SizedBox(height: 10),
                        // Followers, Following, Posts Numbers.
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: NumbersContainerProfile(
                                title: locale.followers,
                                number: profileCubit.userGeneralInfo!
                                        .userGeneralInfo!.followersCount ??
                                    0,
                              ),
                            ),
                            SizedBox(width: size.width * 0.04),
                            Expanded(
                              child: NumbersContainerProfile(
                                title: locale.following,
                                number: profileCubit.userGeneralInfo!
                                        .userGeneralInfo!.followingsCount ??
                                    0,
                              ),
                            ),
                            SizedBox(width: size.width * 0.04),
                            Expanded(
                              child: NumbersContainerProfile(
                                title: locale.posts,
                                number: profileCubit.userGeneralInfo!
                                        .userGeneralInfo!.postsCount ??
                                    0,
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 20),
                        // Buttons Row
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedBtn(
                                title: locale.editProfile,
                                onTap: () => Navigator.pushNamed(
                                    context, kEditProfileViewView),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: ElevatedBtn(
                                title: locale.addFriends,
                                onTap: () => debugPrint("Add Friends"),
                                isFilled: false,
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
            },
          ),

          // Tab Bar
          // const TabBarCustomTabProfile(),
        ],
      ),
    );
  }
}
