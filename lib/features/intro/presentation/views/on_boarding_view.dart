import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:yourbook/core/constants/assets/assets_icons.dart';
import 'package:yourbook/core/constants/assets/assets_images.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';
import 'package:yourbook/core/main_features/presentation/views/widgets/arrow_btn.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/features/intro/presentation/views/widgets/on_boarding_auth_btn.dart';
import 'package:yourbook/features/intro/presentation/views/widgets/on_boarding_slider_dot.dart';
import 'widgets/on_boarding_slider_model.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  int currentIndex = 0;
  final PageController _pageController = PageController(initialPage: 0);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final locale = getL10n(context);
    final preferencesCubit = getPreferencesCubit(context);
    List<OnBoardingSliderModel> slides = getSlides(locale);

    return Scaffold(
      backgroundColor: theme.colorScheme.onPrimary,
      body: SafeArea(
        child: Padding(
          padding:
              EdgeInsetsDirectional.symmetric(horizontal: size.width * 0.05),
          child: Flex(
            direction: Axis.vertical,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //Logo
              Padding(
                padding: EdgeInsetsDirectional.symmetric(
                    vertical: size.height * 0.04),
                child: SvgPicture.asset(
                  AssetsIcons.appLogoSvg,
                  colorFilter: ColorFilter.mode(
                      theme.colorScheme.primary, BlendMode.srcIn),
                ),
              ),
              //Body
              Expanded(
                child: PageView.builder(
                  scrollDirection: Axis.horizontal,
                  controller: _pageController,
                  physics: const BouncingScrollPhysics(),
                  onPageChanged: (value) {
                    setState(() {
                      currentIndex = value;
                    });
                  },
                  itemCount: slides.length,
                  itemBuilder: (_, index) => slides[index],
                ),
              ),
              //Page view Controller
              Container(
                padding: EdgeInsetsDirectional.symmetric(
                    vertical: size.height * 0.04),
                height: size.height * 0.14,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  textDirection: TextDirection.ltr,
                  children: [
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        textDirection: TextDirection.ltr,
                        children: [
                          ArrowBtn(
                            isLeft: true,
                            isFiled: false,
                            onTap: () {
                              if (currentIndex == 0) {
                                Navigator.pop(context);
                              } else {
                                _pageController.previousPage(
                                    duration: const Duration(milliseconds: 180),
                                    curve: Curves.easeInCubic);
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                    Row(
                      textDirection: TextDirection.ltr,
                      children: List.generate(
                        slides.length,
                        (index) => SliderDotOnBoarding(
                          width: currentIndex == index ? 25 : 10,
                          isFilled: currentIndex == index ? true : false,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Row(
                        textDirection: TextDirection.ltr,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Visibility(
                            visible: currentIndex != slides.length - 1,
                            child: ArrowBtn(
                                isLeft: false,
                                isFiled: false,
                                onTap: () {
                                  _pageController.nextPage(
                                      duration:
                                          const Duration(milliseconds: 180),
                                      curve: Curves.easeInCubic);
                                }),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              //Auth Buttons
              Container(
                padding: EdgeInsets.all(size.width * 0.04),
                margin: EdgeInsets.only(bottom: size.width * 0.1),
                height: size.height * 0.1,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: AuthBtnOnBoarding(
                        title: locale.signUp,
                        isFilled: false,
                        onTap: () {
                          preferencesCubit.setLandingViewed();
                          Navigator.of(context).pushNamedAndRemoveUntil(
                              kSignUpView, (route) => false);
                        },
                      ),
                    ),
                    SizedBox(width: size.width * 0.03),
                    Expanded(
                      child: AuthBtnOnBoarding(
                        title: locale.login,
                        isFilled: true,
                        onTap: () {
                          preferencesCubit.setLandingViewed();
                          Navigator.of(context).pushNamedAndRemoveUntil(
                              kLogInView, (route) => false);
                        },
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<OnBoardingSliderModel> getSlides(AppLocalizations locale) => [
        OnBoardingSliderModel(
            image: AssetsImages.welcome,
            title: locale.welcomeTitle,
            description: locale.welcomeSubTitle),
        OnBoardingSliderModel(
            image: AssetsImages.exploreTheFeed,
            title: locale.exploreFeedTitle,
            description: locale.exploreFeedSubTitle),
        OnBoardingSliderModel(
            image: AssetsImages.stayInformed,
            title: locale.stayInformedTitle,
            description: locale.stayInformedSubTitle),
      ];
}
