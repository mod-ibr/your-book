# Localization Usage

## Objective
The aim of this README is to inform how to add a localization for EN or any other language.

## How to add new Language?
1. Go to `core\localization\l10n` inside folder, create new file named: `intl_en.arb` (like `intl_ar.arb` for ar)
2. As shown below, `helloWorld` is the key which be used to call its value `Hello world!`
```arb
    "helloWorld": "Hello world!",
```
3. For adding a dynamic var near any english word, look at the example below:
```arb
    "hello": "Hello {username}",
    "@hello": {
      "placeholders": {
         "username": {
           "type": "String"
         }
      }
    }",
```
4. Let's generate localization files =>>> (simply run the app) it will auto generate in `.dart_tool\flutter_gen\gen_l10n`
the AppLocalizations class to use it later in the code.
5. Now let's use `hello` key (with dynamic string variable) to call it's value in any screen
6. Define:
```dart
    final appLocale = AppLocalizations.of(context)!;
```
7. Call it anywhere:
```dart
    appLocale.hello("name")
```
## How to switch between AR & EN?
There is two ways to change language, change by device settings (Internationalization) or change from in app button (implement function)
### 1- Change by device
When the user changes language from his own device settings and opens app again the app will change to the new language (but will change  to new language only if supported by the app)

### 2- Change language on pressing button:
1. Add below line in MultiProvider, which has child TicketerApp(MyApp)
```dart
    Provider(create: (context) => PreferencesStore(context)),
```
2. Add Observer on MaterialApp for PreferencesStore
3. Create 
```dart
    final preferencesStore = getPreferencesStore(context);
```
3. In MaterialApp, for parameter locale, add:
```dart
    locale: preferencesStore.locale,
```
4. To toggle between AR and EN
```dart
    preferencesStore.toggleLocale,
```
5. Go to `PreferencesStore` class and add `setLocale` function:
```dart
    @action
      void setLocale(String language) {
        _lang = language;
      }
```
6. Let's use the generated variables in arb files in code, just declare
```dart
    final locale = getL10n(context);
```
7. Then use it like the example below for a variable called `"appName": "يوربوك"`
```dart
     locale.appName
```

### Some notes
1.Error (The getter isn't defined...) :
```
The getter '*****' isn't defined for the type 'AppLocalizations'.
Try importing the library that defines '*****', correcting the name to the name of an existing getter, or defining a getter or field named '*****'.
```
Its solution just run `flutter gen-l10n` in the terminal/cmd

2.Date Formatter function:
There is a function called `dateTimeFormatter` it is used to format date and time to any format you need, just call it, and give it `context` and `dateTime` as parameters and it will return Date & Time formatted in any language.
Formats that are mostly used in this app:
"MMM d, h:mm a" => 16 Jan, 6:00PM
"yMMMd" => 16 Jan 2022
"jm" => 6:00PM

3.Number locale function:
There is a function called `numberLocale` it is used to localize any number depend on current language, just call it, and give it `context` and `number` as parameters and it will return number formatted in any language.

4.Symbol locale function:
There is a function called `symbolLocale` it is used to localize any symbol to depend on current language, just call it, and give it `context` and `symbol` as parameters and it will return symbol formatted in any language.

Regards,

Likander & Mod-ibr
