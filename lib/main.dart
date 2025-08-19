import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yourbook/core/constants/constants.dart';
import 'package:yourbook/core/localization/l10n.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/manager/main_cubit/app_main_cubit.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';
import 'package:yourbook/core/theme/theme_data.dart';
import 'package:yourbook/core/utils/app_router.dart';
import 'package:yourbook/core/utils/functions/hide_system_ui.dart';
import 'package:yourbook/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:yourbook/features/comments_reactions/presentation/manager/cubit/comments_reactions_cubit.dart';
import 'package:yourbook/features/home/presentation/manager/home_cubit.dart';
import 'package:yourbook/features/posts/presentation/manager/posts_cubit/posts_cubit.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:yourbook/features/stories/presentation/manager/sotries_cubit.dart';

import 'core/utils/service_locater/service_locater.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.setupServiceLocater();

  hideSystemUI();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<PreferencesCubit>(
          create: (_) => di.sl<PreferencesCubit>()
            ..getLocaleFromCache()
            ..checkIsLandingViewed()
            ..getUserData(),
        ),
        BlocProvider<AuthCubit>(create: (_) => di.sl<AuthCubit>()),
        BlocProvider<AppMainCubit>(create: (_) => di.sl<AppMainCubit>()),
        BlocProvider<ProfileCubit>(create: (_) => di.sl<ProfileCubit>()),
        BlocProvider<BookCubit>(create: (_) => di.sl<BookCubit>()),
        BlocProvider<HomeCubit>(create: (_) => di.sl<HomeCubit>()),
        BlocProvider<PostsCubit>(create: (_) => di.sl<PostsCubit>()),
        BlocProvider<CommentsReactionsCubit>(create: (_) => di.sl<CommentsReactionsCubit>()),
        BlocProvider<StoriesCubit>(create: (_) => di.sl<StoriesCubit>()),

      ],
      // child: const YourbookApp(),
      child: DevicePreview(
        enabled: !kReleaseMode,
        builder: (context) => const YourbookApp(),
      ),
    ),
  );
}

class YourbookApp extends StatelessWidget {
  const YourbookApp({super.key});

  @override
  Widget build(BuildContext context) {
    final preferencesCubit = getPreferencesCubit(context, listen: true);

    return MaterialApp(
      navigatorKey: globalNavigatorKey,
      debugShowCheckedModeBanner: false,
      title: preferencesCubit.isLang("ar") ? 'يوربوك' : 'Yourbook',
      theme: kLightThemeData,
      supportedLocales: L10n.supportedLocales,
      localizationsDelegates: L10n.localizationsDelegates,
      locale: preferencesCubit.locale,
      onGenerateRoute: AppRouter.generateRoute,
      // initialRoute: kAccountSetupView,
    );
  }
}
