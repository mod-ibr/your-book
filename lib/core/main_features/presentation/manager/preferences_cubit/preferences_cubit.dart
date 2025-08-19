import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yourbook/core/constants/constants.dart';
import 'package:yourbook/core/localization/l10n.dart';

part 'preferences_state.dart';

class PreferencesCubit extends Cubit<PreferencesState> {
  final SharedPreferences sharedPreferences;

  PreferencesCubit({required this.sharedPreferences})
      : super(PreferencesInitial());

  //For Localization
  String _lang = "en";
  Locale get locale => Locale(_lang);

  Future<void> setLocale(String language) async {
    if (!L10n.supportedLocales.contains(Locale(language))) return;
    _lang = language;
    await _saveDataSharedPreference(key: kLocale, value: language);
    emit(PreferencesInitial());
  }

  String getLocaleFromCache() {
    _lang = _getDataFromSharedPreference(key: kLocale) ?? "en";
    emit(PreferencesInitial());
    return _lang;
  }

  bool isLang(String lang) => _lang == lang;

  //For Auth
  String? _userToken;
  String? get userToken => _userToken;

  Future<void> saveUserToken(String token) async {
    _userToken = token;
    await _saveDataSharedPreference(key: kUserToken, value: _userToken);
  }

  bool? _isUserDataCompleted;
  bool? get isUserDataCompleted => _isUserDataCompleted;

  Future<void> saveIsUserDataCompleted(bool isUserDataCompleted) async {
    _isUserDataCompleted = isUserDataCompleted;
    await _saveDataSharedPreference(
        key: kIsUserDataCompleted, value: _isUserDataCompleted);
  }

  Future<void> getUserData() async {
    final userToken = await _getDataFromSharedPreference(key: kUserToken);
    if (userToken != null) {
      _userToken = userToken;
    }
    final isUserDataCompleted =
        await _getDataFromSharedPreference(key: kIsUserDataCompleted);
    if (isUserDataCompleted != null) {
      _isUserDataCompleted = isUserDataCompleted;
    }
  }

  Future<void> removeUserToken() async {
    await _removeData(key: kUserToken);
    _userToken = null;
  }

  //For landing view
  late bool _isLandingViewed;
  bool get isLandingViewed => _isLandingViewed;
  void checkIsLandingViewed() => _isLandingViewed =
      _getDataFromSharedPreference(key: kIsLandingViewed) ?? false;

  Future<void> setLandingViewed() async {
    _isLandingViewed = true;
    await _saveDataSharedPreference(
        key: kIsLandingViewed, value: _isLandingViewed);
  }

  //For SharedPreferences
  dynamic _getDataFromSharedPreference({required String key}) =>
      sharedPreferences.get(key);

  Future<bool> _saveDataSharedPreference(
      {required String key, required dynamic value}) async {
    if (value is bool) {
      return await sharedPreferences.setBool(key, value);
    } else if (value is String) {
      return await sharedPreferences.setString(key, value);
    } else if (value is int) {
      return await sharedPreferences.setInt(key, value);
    } else if (value is Map) {
      return await sharedPreferences.setString(key, json.encode(value));
    } else {
      return await sharedPreferences.setDouble(key, value);
    }
  }

  //Used to remove a specific variable in SharedPreferences
  Future<bool> _removeData({required String key}) async =>
      await sharedPreferences.remove(key);

  //Used to clear all data in SharedPreferences
  Future<void> clearLocalData() async {
    await sharedPreferences.clear();
  }
}

PreferencesCubit getPreferencesCubit(BuildContext context,
        {bool listen = false}) =>
    BlocProvider.of<PreferencesCubit>(context, listen: listen);
