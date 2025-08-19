import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/main_features/data/models/list_books_response/book_data.dart';
import 'package:yourbook/core/main_features/presentation/views/app_main_view.dart';
import 'package:yourbook/core/main_features/presentation/views/book_view/book_details_view.dart';
import 'package:yourbook/core/main_features/presentation/views/book_view/sub_book_details_view.dart';
import 'package:yourbook/core/main_features/presentation/views/error_view.dart';
import 'package:yourbook/fake_view.dart';
import 'package:yourbook/features/auth/presentation/view/login_view.dart';
import 'package:yourbook/features/auth/presentation/view/new_password_view.dart';
import 'package:yourbook/features/auth/presentation/view/otp_view.dart';
import 'package:yourbook/features/auth/presentation/view/reset_password_view.dart';
import 'package:yourbook/features/auth/presentation/view/sign_up_view.dart';
import 'package:yourbook/features/chat/presentation/cubit/ui_handler_cubit.dart';
import 'package:yourbook/features/chat/presentation/view/chat.dart';
import 'package:yourbook/features/chat/presentation/view/single_chat.dart';
import 'package:yourbook/features/comments_reactions/presentation/view/screens/reactions.dart';
import 'package:yourbook/features/home/presentation/view/category_details_view.dart';
import 'package:yourbook/features/home/presentation/view/category_view.dart';
import 'package:yourbook/features/home/presentation/view/friends_view.dart';
import 'package:yourbook/features/home/presentation/view/home_view.dart';
import 'package:yourbook/features/home/presentation/view/notification_view.dart';
import 'package:yourbook/features/home/presentation/view/trend_details.view.dart';
import 'package:yourbook/features/home/presentation/view/trend_now_view.dart';
import 'package:yourbook/features/intro/presentation/views/language_view.dart';
import 'package:yourbook/features/intro/presentation/views/on_boarding_view.dart';
import 'package:yourbook/features/posts/presentation/view/add_post_view.dart';
import 'package:yourbook/features/profile/presentation/views/block_list.dart';
import 'package:yourbook/features/profile/presentation/views/edit_profile_view.dart';
import 'package:yourbook/features/profile/presentation/views/time_spend.dart';
import 'package:yourbook/features/settings/presentation/views/about_us_view.dart';
import 'package:yourbook/features/settings/presentation/views/contact_info_view.dart';
import 'package:yourbook/features/settings/presentation/views/contact_us_view.dart';
import 'package:yourbook/features/settings/presentation/views/help_center_view.dart';
import 'package:yourbook/features/settings/presentation/views/privacy_view.dart';
import 'package:yourbook/features/settings/presentation/views/settings_view.dart';
import 'package:yourbook/features/settings/presentation/views/terms_view.dart';
import 'package:yourbook/features/stories/presentation/view/create_audio_story_view.dart';
import 'package:yourbook/features/stories/presentation/view/create_media_story_view.dart';
import 'package:yourbook/features/stories/presentation/view/create_text_story_view.dart';

import '../../features/intro/presentation/views/splash_view.dart';
import '../../features/profile/presentation/views/account_setup.dart';

//Intro
const kSplashView = "/";
const kLanguageView = "/LanguageView";
const kOnBoardingView = "/onBoardingView";

//Auth
const kLogInView = "/logInViewAuth";
const kSignUpView = "/signUpView";
const kResetPasswordView = "/resetPasswordView";
const kOtpView = "/otpView";
const kNewPasswordView = "/newPasswordView";

// Profile
const kAccountSetupView = "/accountSetupView";
const kEditProfileViewView = "/editProfileViewView";

// Book
const kBookDetailsView = "/bookDetailsView";
const kSubBookDetailsView = "/subBookDetailsView";

// App Main
const kMainView = "/mainView";

//Home
const kHomeView = "/homeView";
const kTrendNowView = "/trendNowView";
const kTrendNowDetailsView = "/trendNowDetailsView";
const kNotificationView = "/notificationView";
const kCategoryView = "/categoryView";
const kCategoryDetailsView = "/categoryDetailsView";
const kFriendsView = "/discoverFriendsView";
const kAddPostView = "/addPostView";
const kAddTextStoryView = "/addTextStoryView";
const kAddMediaStoryView = "/addMediaStoryView";
const kAddAudioStoryView = "/addAudioStoryView";
const kFakeView = "/fakeView";
// settings
const kSettingsView = "/settingsView";
const kPrivacyView = "/privacyView";
const kTermsView = "/termsView";
const kAboutUsView = "/aboutUsView";
const kContactInfoView = "/contactInfoView";
const kContactUsView = "/contactUsView";
const kHelpCenterView = "/helpCenterView";
const kBlockListView = "/blockListView";
const kTimeSpendView = "/kTimeSpendView";

//Common
const kErrorView = "/errorView";

// chat
const kChatView = "/chatView";
const kSingleChatView = '/singleChatView';

// post
const kReactionsView = "/reactionsView";

class AppRouter {
  AppRouter._();

  static Route? generateRoute(RouteSettings route) {
    switch (route.name) {
      //Onboarding (Intro, splash)
      case kSplashView:
        return MaterialPageRoute(builder: (context) => const SplashView());
      case kLanguageView:
        return MaterialPageRoute(builder: (context) => const LanguageView());
      case kOnBoardingView:
        return MaterialPageRoute(builder: (context) => const OnBoardingView());
      case kFakeView:
        return MaterialPageRoute(builder: (context) => const FakeView());

      //Auth
      case kLogInView:
        return MaterialPageRoute(builder: (context) => const LoginView());
      case kSignUpView:
        return MaterialPageRoute(builder: (context) => const SignUpView());
      case kResetPasswordView:
        return MaterialPageRoute(
            builder: (context) => const ResetPasswordView());
      case kOtpView:
        return MaterialPageRoute(builder: (context) => const OtpView());
      case kNewPasswordView:
        return MaterialPageRoute(builder: (context) => const NewPasswordView());
      // App Main view
      case kMainView:
        return MaterialPageRoute(builder: (context) => const AppMainView());
      // Profile
      case kAccountSetupView:
        return MaterialPageRoute(builder: (context) => const AccountSetup());
      case kEditProfileViewView:
        return MaterialPageRoute(builder: (context) => const EditProfileView());
      case kChatView:
        return MaterialPageRoute(
          builder: (context) => BlocProvider<UIHandlerCubit>(
            create: (context) => UIHandlerCubit(),
            child: const ChatView(),
          ),
        );

      case kSingleChatView:
        {
          final args = route.arguments as Map<String, dynamic>;

          return MaterialPageRoute(
            builder: (context) => SingleChatView(
              user: args['user'] ?? args,
              isGroup: args['isGroup'] ?? false,
            ),
          );
        }

      // posts
      case kReactionsView:
        {
          final args = route.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
              builder: (context) => ReactionsScreen(
                  reactedId: args['reactedId'], reactions: args['reactions']));
        }
      //Book
      case kBookDetailsView:
        {
          final args = route.arguments as BookData;

          return MaterialPageRoute(
            builder: (context) => BookDetailsView(bookData: args),
          );
        }
      case kSubBookDetailsView:
        {
          final args = route.arguments as BookData;

          return MaterialPageRoute(
            builder: (context) => SubBookDetailsView(bookData: args),
          );
        }
      //Home
      case kHomeView:
        return MaterialPageRoute(builder: (context) => const HomeView());
      case kTrendNowView:
        return MaterialPageRoute(builder: (context) => TrendingNowView());
      case kAddPostView:
        return MaterialPageRoute(builder: (context) => const AddPostView());
      case kAddTextStoryView:
        return MaterialPageRoute(
            builder: (context) => const CreateTextStoryView());
      case kAddMediaStoryView:
        return MaterialPageRoute(
            builder: (context) => const CreateMediaStoryView());

      case kAddAudioStoryView:
        return MaterialPageRoute(
            builder: (context) => const CreateAudioStoryView());

      case kNotificationView:
        return MaterialPageRoute(
            builder: (context) => const NotificationView());
      case kCategoryView:
        return MaterialPageRoute(builder: (context) => const CategoryView());
      case kFriendsView:
        return MaterialPageRoute(builder: (context) => const FriendsView());
      case kCategoryDetailsView:
        {
          final args = route.arguments as String;
          return MaterialPageRoute(
              builder: (context) => CategoryDetailsView(title: args));
        }
      case kTrendNowDetailsView:
        {
          final args = route.arguments as String;
          return MaterialPageRoute(
              builder: (context) => TrendDetailsView(title: args));
        }
      // settings
      case kSettingsView:
        return MaterialPageRoute(builder: (context) => const SettingsView());
      case kPrivacyView:
        return MaterialPageRoute(
            builder: (context) => const PrivacyPolicyView());
      case kTermsView:
        return MaterialPageRoute(
            builder: (context) => const TermsAndConditionsView());
      case kHelpCenterView:
        return MaterialPageRoute(builder: (context) => const HelpCenterView());
      case kAboutUsView:
        return MaterialPageRoute(builder: (context) => const AboutUsView());
      case kContactInfoView:
        return MaterialPageRoute(builder: (context) => const ConatctInfoView());
      case kContactUsView:
        return MaterialPageRoute(builder: (context) => const ConatctUsView());
      case kBlockListView:
        return MaterialPageRoute(builder: (context) => const BlockListView());
      case kTimeSpendView:
        return MaterialPageRoute(builder: (context) => const TimeSpendView());

      //Common
      case kErrorView:
        {
          final args = route.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) => ErrorView(
              title: args['title'],
              error: args['error'],
            ),
          );
        }

      default:
        return MaterialPageRoute(builder: (context) => const ErrorView());
    }
  }
}
