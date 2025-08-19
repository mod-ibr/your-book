import 'package:flutter/material.dart';

//* For  app logic:
GlobalKey<NavigatorState> globalNavigatorKey = GlobalKey<NavigatorState>();

//*For App theme
//Fonts
const String kCairoMainFont = "Cairo";

//* Constants for Core, ex: ApiService, etc...
const String kLocale = "locale";
const String kIsLandingViewed = "isLandingViewed";
const String kUserToken = "UserToken";
const String kIsUserDataCompleted = "isUserDataCompleted";
//Validators:
const emailRegex = r'^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$';
RegExp passwordRegex = RegExp(
  r'^(?=.*[a-z])' // At least one lowercase letter
  r'(?=.*[A-Z])' // At least one uppercase letter
  r'(?=.*\d)' // At least one digit
  r'(?=.*[\W_])' // At least one special character (symbol)
  r'.{8,}', // Minimum length of 8 characters
);
//*API Services:
const String kBaseUrl = "https://dev.yoursbooks.com";
const String kClientSecret = "OjSVxHST8YEttCirQmRT9QMB3zlr34ZIbzHTIm7B";
// const String kBaseUrl = "https://fe4its.com";
