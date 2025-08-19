import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yourbook/core/main_features/data/repo/book_repo/book_repo.dart';
import 'package:yourbook/core/main_features/data/repo/book_repo/book_repo_impl.dart';
import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';
import 'package:yourbook/core/main_features/presentation/manager/main_cubit/app_main_cubit.dart';
import 'package:yourbook/core/main_features/presentation/manager/preferences_cubit/preferences_cubit.dart';
import 'package:yourbook/core/network/network_connection_checker.dart';
import 'package:yourbook/core/services/api_services_dio.dart';
import 'package:yourbook/features/auth/data/repo/auth_repo.dart';
import 'package:yourbook/features/auth/data/repo/auth_repo_impl.dart';
import 'package:yourbook/features/auth/presentation/manager/auth_cubit/auth_cubit.dart';
import 'package:yourbook/features/comments_reactions/data/repo/comment_repo.dart';
import 'package:yourbook/features/comments_reactions/data/repo/comment_repo_impl.dart';
import 'package:yourbook/features/comments_reactions/presentation/manager/cubit/comments_reactions_cubit.dart';
import 'package:yourbook/features/home/data/repo/home_repo.dart';
import 'package:yourbook/features/home/data/repo/home_repo_imp.dart';
import 'package:yourbook/features/home/presentation/manager/home_cubit.dart';
import 'package:yourbook/features/posts/data/repo/posts_repo.dart';
import 'package:yourbook/features/posts/data/repo/posts_repo_impl.dart';
import 'package:yourbook/features/posts/presentation/manager/posts_cubit/posts_cubit.dart';
import 'package:yourbook/features/profile/data/repo/profile_repo_impl.dart';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';
import 'package:yourbook/features/stories/data/repo/stories_repo.dart';
import 'package:yourbook/features/stories/data/repo/stories_repo_imp.dart';
import 'package:yourbook/features/stories/presentation/manager/sotries_cubit.dart';
import '../../../features/profile/data/repo/profile_repo.dart';
import 'core/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocater() async {
  //! Features
  //* Cubit

  // Preferences Cubit
  sl.registerLazySingleton<PreferencesCubit>(
    () => PreferencesCubit(
      sharedPreferences: sl<SharedPreferences>(),
    ),
  );

  // Auth Cubit
  sl.registerLazySingleton<AuthCubit>(
    () => AuthCubit(
      preferencesServices: sl<PreferencesCubit>(),
      authRepo: sl<AuthRepo>(),
      networkConnectionChecker: sl<NetworkConnectionChecker>(),
    ),
  );

  // App Main
  sl.registerLazySingleton<AppMainCubit>(
    () => AppMainCubit(),
  );

  // Profile Cubit
  sl.registerLazySingleton<ProfileCubit>(
    () => ProfileCubit(
      preferenceCubit: sl<PreferencesCubit>(),
      profileRepo: sl<ProfileRepo>(),
      networkConnectionChecker: sl<NetworkConnectionChecker>(),
    ),
  );

  // Book Cubit
  sl.registerLazySingleton<BookCubit>(
    () => BookCubit(
      preferenceCubit: sl<PreferencesCubit>(),
      bookRepo: sl<BookRepo>(),
      networkConnectionChecker: sl<NetworkConnectionChecker>(),
    ),
  );
  // home cubit
  sl.registerLazySingleton<HomeCubit>(
    () => HomeCubit(
      homeRepo: sl<HomeRepo>(),
      preferencesCubit: sl<PreferencesCubit>(),
      networkConnectionChecker: sl<NetworkConnectionChecker>(),
    ),
  );

  // Posts Cubit
  sl.registerFactory<PostsCubit>(
    () => PostsCubit(
      postsRepo: sl<PostsRepo>(),
      preferenceCubit: sl<PreferencesCubit>(),
      networkConnectionChecker: sl<NetworkConnectionChecker>(),
    ),
  );


  // Comments and Reactions Cubit
  sl.registerLazySingleton<CommentsReactionsCubit>(
    () => CommentsReactionsCubit(
      networkConnectionChecker: sl(),
      commentsRepo: sl(),
      preferencesCubit: sl(),
    ),
  );

  // stories cubit
  sl.registerLazySingleton<StoriesCubit>(
    () => StoriesCubit(
      storiesRepo: sl(),
      preferenceCubit: sl(),
      networkConnectionChecker: sl(),
    ),
  );
  //* Repositories
  // Auth Repository
  sl.registerLazySingleton<AuthRepo>(
      () => AuthRepoImpl(dioApiServices: sl<DioApiServices>()));
// Profile Repository
  sl.registerLazySingleton<ProfileRepo>(
      () => ProfileRepoImpl(dioApiServices: sl<DioApiServices>()));
  // home repository
  sl.registerLazySingleton<HomeRepo>(
    () => HomeRepoImpl(
      dioApiServices: sl<DioApiServices>(),
    ),
  );
  // post repo
  sl.registerLazySingleton<PostsRepo>(
      () => PostsRepoImpl(dioApiServices: sl()));


  sl.registerLazySingleton<BookRepo>(
      () => BookRepoImpl(dioApiServices: sl<DioApiServices>()));
  // comments reaction repo
  sl.registerLazySingleton<CommentsRepo>(() => CommentsRepoImpl(dioApiServices: sl()));
  // stories repo
  sl.registerLazySingleton<StoriesRepo>(() => StoriesRepoImpl(dioApiServices: sl()));

  //! Core
  //ApiService
  sl.registerLazySingleton<DioApiServices>(() =>
      DioApiServices(dio: sl<Dio>(), preferenceCubit: sl<PreferencesCubit>()));
  //NetworkConnectionChecker
  sl.registerLazySingleton<NetworkConnectionChecker>(() =>
      NetworkConnectionCheckerImpl(
          internetConnectionChecker: sl<InternetConnectionChecker>()));

  //! External
  //ex: Dio, Http, shared preferences etc...
  sl.registerLazySingleton<Dio>(() => Dio());
  sl.registerLazySingleton(() => InternetConnectionChecker());
  await setUpSharedPreference(sl);
}
