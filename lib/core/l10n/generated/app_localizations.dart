import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('pt'),
    Locale('ru'),
    Locale('tr'),
    Locale('ur'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Mimi Learning World'**
  String get appTitle;

  /// No description provided for @chooseWorld.
  ///
  /// In en, this message translates to:
  /// **'Choose a world'**
  String get chooseWorld;

  /// No description provided for @mimiName.
  ///
  /// In en, this message translates to:
  /// **'Mimi'**
  String get mimiName;

  /// No description provided for @categoryColors.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get categoryColors;

  /// No description provided for @categoryShapes.
  ///
  /// In en, this message translates to:
  /// **'Shapes'**
  String get categoryShapes;

  /// No description provided for @categoryProfessions.
  ///
  /// In en, this message translates to:
  /// **'Jobs'**
  String get categoryProfessions;

  /// No description provided for @categoryFruits.
  ///
  /// In en, this message translates to:
  /// **'Fruits'**
  String get categoryFruits;

  /// No description provided for @categoryVegetables.
  ///
  /// In en, this message translates to:
  /// **'Veggies'**
  String get categoryVegetables;

  /// No description provided for @categoryAnimals.
  ///
  /// In en, this message translates to:
  /// **'Animals'**
  String get categoryAnimals;

  /// No description provided for @categoryToys.
  ///
  /// In en, this message translates to:
  /// **'Toys'**
  String get categoryToys;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @caregiver.
  ///
  /// In en, this message translates to:
  /// **'Caregiver'**
  String get caregiver;

  /// No description provided for @caregiverPrompt.
  ///
  /// In en, this message translates to:
  /// **'What is {a} + {b}?'**
  String caregiverPrompt(int a, int b);

  /// No description provided for @caregiverHint.
  ///
  /// In en, this message translates to:
  /// **'This pause is only a simple confirmation. It is not a security lock.'**
  String get caregiverHint;

  /// No description provided for @sound.
  ///
  /// In en, this message translates to:
  /// **'Sound'**
  String get sound;

  /// No description provided for @music.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get music;

  /// No description provided for @animation.
  ///
  /// In en, this message translates to:
  /// **'Animation'**
  String get animation;

  /// No description provided for @reducedMotion.
  ///
  /// In en, this message translates to:
  /// **'Reduced motion'**
  String get reducedMotion;

  /// No description provided for @haptics.
  ///
  /// In en, this message translates to:
  /// **'Haptic feedback'**
  String get haptics;

  /// No description provided for @visualEffects.
  ///
  /// In en, this message translates to:
  /// **'Visual effects'**
  String get visualEffects;

  /// No description provided for @visualLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get visualLow;

  /// No description provided for @visualMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get visualMedium;

  /// No description provided for @visualHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get visualHigh;

  /// No description provided for @difficulty.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get difficulty;

  /// No description provided for @difficultyEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get difficultyEasy;

  /// No description provided for @difficultyMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get difficultyMedium;

  /// No description provided for @difficultyAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get difficultyAdvanced;

  /// No description provided for @hints.
  ///
  /// In en, this message translates to:
  /// **'Gentle hints'**
  String get hints;

  /// No description provided for @textSize.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get textSize;

  /// No description provided for @textSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get textSmall;

  /// No description provided for @textMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get textMedium;

  /// No description provided for @textLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get textLarge;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @resetSettings.
  ///
  /// In en, this message translates to:
  /// **'Reset settings'**
  String get resetSettings;

  /// No description provided for @resetDone.
  ///
  /// In en, this message translates to:
  /// **'Settings reset'**
  String get resetDone;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @aboutBody.
  ///
  /// In en, this message translates to:
  /// **'Mimi Learning World is a calm educational app for children. It does not diagnose, treat, or claim to improve autism. Caregiver confirmation is a simple pause, not a security lock. No personal data is collected. The app works offline and has no ads.'**
  String get aboutBody;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get restart;

  /// No description provided for @nextRound.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextRound;

  /// No description provided for @wellDone.
  ///
  /// In en, this message translates to:
  /// **'Nice work'**
  String get wellDone;

  /// No description provided for @hintAction.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get hintAction;

  /// No description provided for @progressCount.
  ///
  /// In en, this message translates to:
  /// **'{placed} of {total}'**
  String progressCount(int placed, int total);

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @onLabel.
  ///
  /// In en, this message translates to:
  /// **'On'**
  String get onLabel;

  /// No description provided for @offLabel.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get offLabel;

  /// No description provided for @mimiIdleLabel.
  ///
  /// In en, this message translates to:
  /// **'Mimi is resting'**
  String get mimiIdleLabel;

  /// No description provided for @mimiHappyLabel.
  ///
  /// In en, this message translates to:
  /// **'Mimi is happy'**
  String get mimiHappyLabel;

  /// No description provided for @mimiEncourageLabel.
  ///
  /// In en, this message translates to:
  /// **'Mimi is cheering for you'**
  String get mimiEncourageLabel;

  /// No description provided for @mimiCelebrateLabel.
  ///
  /// In en, this message translates to:
  /// **'Mimi is celebrating'**
  String get mimiCelebrateLabel;

  /// No description provided for @mimiSleepLabel.
  ///
  /// In en, this message translates to:
  /// **'Mimi is sleeping'**
  String get mimiSleepLabel;

  /// No description provided for @colorRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get colorRed;

  /// No description provided for @colorBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get colorBlue;

  /// No description provided for @colorYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get colorYellow;

  /// No description provided for @colorGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get colorGreen;

  /// No description provided for @colorOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get colorOrange;

  /// No description provided for @colorPurple.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get colorPurple;

  /// No description provided for @colorPink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get colorPink;

  /// No description provided for @colorBrown.
  ///
  /// In en, this message translates to:
  /// **'Brown'**
  String get colorBrown;

  /// No description provided for @colorBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get colorBlack;

  /// No description provided for @colorWhite.
  ///
  /// In en, this message translates to:
  /// **'White'**
  String get colorWhite;

  /// No description provided for @colorGray.
  ///
  /// In en, this message translates to:
  /// **'Gray'**
  String get colorGray;

  /// No description provided for @colorTurquoise.
  ///
  /// In en, this message translates to:
  /// **'Turquoise'**
  String get colorTurquoise;

  /// No description provided for @colorPeach.
  ///
  /// In en, this message translates to:
  /// **'Peach'**
  String get colorPeach;

  /// No description provided for @colorGold.
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get colorGold;

  /// No description provided for @colorNavy.
  ///
  /// In en, this message translates to:
  /// **'Navy'**
  String get colorNavy;

  /// No description provided for @shapeCircle.
  ///
  /// In en, this message translates to:
  /// **'Circle'**
  String get shapeCircle;

  /// No description provided for @shapeSquare.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get shapeSquare;

  /// No description provided for @shapeTriangle.
  ///
  /// In en, this message translates to:
  /// **'Triangle'**
  String get shapeTriangle;

  /// No description provided for @shapeStar.
  ///
  /// In en, this message translates to:
  /// **'Star'**
  String get shapeStar;

  /// No description provided for @shapeHeart.
  ///
  /// In en, this message translates to:
  /// **'Heart'**
  String get shapeHeart;

  /// No description provided for @shapeRectangle.
  ///
  /// In en, this message translates to:
  /// **'Rectangle'**
  String get shapeRectangle;

  /// No description provided for @shapeOval.
  ///
  /// In en, this message translates to:
  /// **'Oval'**
  String get shapeOval;

  /// No description provided for @shapeDiamond.
  ///
  /// In en, this message translates to:
  /// **'Diamond'**
  String get shapeDiamond;

  /// No description provided for @shapePentagon.
  ///
  /// In en, this message translates to:
  /// **'Pentagon'**
  String get shapePentagon;

  /// No description provided for @shapeHexagon.
  ///
  /// In en, this message translates to:
  /// **'Hexagon'**
  String get shapeHexagon;

  /// No description provided for @shapeCrescent.
  ///
  /// In en, this message translates to:
  /// **'Crescent'**
  String get shapeCrescent;

  /// No description provided for @shapePlus.
  ///
  /// In en, this message translates to:
  /// **'Plus'**
  String get shapePlus;

  /// No description provided for @shapeOctagon.
  ///
  /// In en, this message translates to:
  /// **'Octagon'**
  String get shapeOctagon;

  /// No description provided for @shapeArrow.
  ///
  /// In en, this message translates to:
  /// **'Arrow'**
  String get shapeArrow;

  /// No description provided for @shapeCloud.
  ///
  /// In en, this message translates to:
  /// **'Cloud'**
  String get shapeCloud;

  /// No description provided for @fruitApple.
  ///
  /// In en, this message translates to:
  /// **'Apple'**
  String get fruitApple;

  /// No description provided for @fruitBanana.
  ///
  /// In en, this message translates to:
  /// **'Banana'**
  String get fruitBanana;

  /// No description provided for @fruitStrawberry.
  ///
  /// In en, this message translates to:
  /// **'Strawberry'**
  String get fruitStrawberry;

  /// No description provided for @fruitOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get fruitOrange;

  /// No description provided for @fruitGrapes.
  ///
  /// In en, this message translates to:
  /// **'Grapes'**
  String get fruitGrapes;

  /// No description provided for @fruitWatermelon.
  ///
  /// In en, this message translates to:
  /// **'Watermelon'**
  String get fruitWatermelon;

  /// No description provided for @fruitPear.
  ///
  /// In en, this message translates to:
  /// **'Pear'**
  String get fruitPear;

  /// No description provided for @fruitCherry.
  ///
  /// In en, this message translates to:
  /// **'Cherry'**
  String get fruitCherry;

  /// No description provided for @fruitPineapple.
  ///
  /// In en, this message translates to:
  /// **'Pineapple'**
  String get fruitPineapple;

  /// No description provided for @fruitPeach.
  ///
  /// In en, this message translates to:
  /// **'Peach'**
  String get fruitPeach;

  /// No description provided for @fruitLemon.
  ///
  /// In en, this message translates to:
  /// **'Lemon'**
  String get fruitLemon;

  /// No description provided for @fruitKiwi.
  ///
  /// In en, this message translates to:
  /// **'Kiwi'**
  String get fruitKiwi;

  /// No description provided for @fruitMango.
  ///
  /// In en, this message translates to:
  /// **'Mango'**
  String get fruitMango;

  /// No description provided for @fruitBlueberry.
  ///
  /// In en, this message translates to:
  /// **'Blueberry'**
  String get fruitBlueberry;

  /// No description provided for @fruitCoconut.
  ///
  /// In en, this message translates to:
  /// **'Coconut'**
  String get fruitCoconut;

  /// No description provided for @vegCarrot.
  ///
  /// In en, this message translates to:
  /// **'Carrot'**
  String get vegCarrot;

  /// No description provided for @vegBroccoli.
  ///
  /// In en, this message translates to:
  /// **'Broccoli'**
  String get vegBroccoli;

  /// No description provided for @vegTomato.
  ///
  /// In en, this message translates to:
  /// **'Tomato'**
  String get vegTomato;

  /// No description provided for @vegCucumber.
  ///
  /// In en, this message translates to:
  /// **'Cucumber'**
  String get vegCucumber;

  /// No description provided for @vegCorn.
  ///
  /// In en, this message translates to:
  /// **'Corn'**
  String get vegCorn;

  /// No description provided for @vegPotato.
  ///
  /// In en, this message translates to:
  /// **'Potato'**
  String get vegPotato;

  /// No description provided for @vegBellPepper.
  ///
  /// In en, this message translates to:
  /// **'Pepper'**
  String get vegBellPepper;

  /// No description provided for @vegOnion.
  ///
  /// In en, this message translates to:
  /// **'Onion'**
  String get vegOnion;

  /// No description provided for @vegLettuce.
  ///
  /// In en, this message translates to:
  /// **'Lettuce'**
  String get vegLettuce;

  /// No description provided for @vegEggplant.
  ///
  /// In en, this message translates to:
  /// **'Eggplant'**
  String get vegEggplant;

  /// No description provided for @vegPumpkin.
  ///
  /// In en, this message translates to:
  /// **'Pumpkin'**
  String get vegPumpkin;

  /// No description provided for @vegPeas.
  ///
  /// In en, this message translates to:
  /// **'Peas'**
  String get vegPeas;

  /// No description provided for @vegMushroom.
  ///
  /// In en, this message translates to:
  /// **'Mushroom'**
  String get vegMushroom;

  /// No description provided for @vegCabbage.
  ///
  /// In en, this message translates to:
  /// **'Cabbage'**
  String get vegCabbage;

  /// No description provided for @vegRadish.
  ///
  /// In en, this message translates to:
  /// **'Radish'**
  String get vegRadish;

  /// No description provided for @animalBunny.
  ///
  /// In en, this message translates to:
  /// **'Bunny'**
  String get animalBunny;

  /// No description provided for @animalCat.
  ///
  /// In en, this message translates to:
  /// **'Cat'**
  String get animalCat;

  /// No description provided for @animalDog.
  ///
  /// In en, this message translates to:
  /// **'Dog'**
  String get animalDog;

  /// No description provided for @animalElephant.
  ///
  /// In en, this message translates to:
  /// **'Elephant'**
  String get animalElephant;

  /// No description provided for @animalBird.
  ///
  /// In en, this message translates to:
  /// **'Bird'**
  String get animalBird;

  /// No description provided for @animalFish.
  ///
  /// In en, this message translates to:
  /// **'Fish'**
  String get animalFish;

  /// No description provided for @animalLion.
  ///
  /// In en, this message translates to:
  /// **'Lion'**
  String get animalLion;

  /// No description provided for @animalBear.
  ///
  /// In en, this message translates to:
  /// **'Bear'**
  String get animalBear;

  /// No description provided for @animalDuck.
  ///
  /// In en, this message translates to:
  /// **'Duck'**
  String get animalDuck;

  /// No description provided for @animalButterfly.
  ///
  /// In en, this message translates to:
  /// **'Butterfly'**
  String get animalButterfly;

  /// No description provided for @animalTurtle.
  ///
  /// In en, this message translates to:
  /// **'Turtle'**
  String get animalTurtle;

  /// No description provided for @animalHorse.
  ///
  /// In en, this message translates to:
  /// **'Horse'**
  String get animalHorse;

  /// No description provided for @animalCow.
  ///
  /// In en, this message translates to:
  /// **'Cow'**
  String get animalCow;

  /// No description provided for @animalMonkey.
  ///
  /// In en, this message translates to:
  /// **'Monkey'**
  String get animalMonkey;

  /// No description provided for @animalOwl.
  ///
  /// In en, this message translates to:
  /// **'Owl'**
  String get animalOwl;

  /// No description provided for @jobDoctor.
  ///
  /// In en, this message translates to:
  /// **'Doctor'**
  String get jobDoctor;

  /// No description provided for @jobChef.
  ///
  /// In en, this message translates to:
  /// **'Chef'**
  String get jobChef;

  /// No description provided for @jobFirefighter.
  ///
  /// In en, this message translates to:
  /// **'Firefighter'**
  String get jobFirefighter;

  /// No description provided for @jobTeacher.
  ///
  /// In en, this message translates to:
  /// **'Teacher'**
  String get jobTeacher;

  /// No description provided for @jobPoliceOfficer.
  ///
  /// In en, this message translates to:
  /// **'Police'**
  String get jobPoliceOfficer;

  /// No description provided for @jobFarmer.
  ///
  /// In en, this message translates to:
  /// **'Farmer'**
  String get jobFarmer;

  /// No description provided for @jobPilot.
  ///
  /// In en, this message translates to:
  /// **'Pilot'**
  String get jobPilot;

  /// No description provided for @jobNurse.
  ///
  /// In en, this message translates to:
  /// **'Nurse'**
  String get jobNurse;

  /// No description provided for @jobArtist.
  ///
  /// In en, this message translates to:
  /// **'Artist'**
  String get jobArtist;

  /// No description provided for @jobMusician.
  ///
  /// In en, this message translates to:
  /// **'Musician'**
  String get jobMusician;

  /// No description provided for @jobBuilder.
  ///
  /// In en, this message translates to:
  /// **'Builder'**
  String get jobBuilder;

  /// No description provided for @jobVeterinarian.
  ///
  /// In en, this message translates to:
  /// **'Vet'**
  String get jobVeterinarian;

  /// No description provided for @jobAstronaut.
  ///
  /// In en, this message translates to:
  /// **'Astronaut'**
  String get jobAstronaut;

  /// No description provided for @jobDentist.
  ///
  /// In en, this message translates to:
  /// **'Dentist'**
  String get jobDentist;

  /// No description provided for @jobBaker.
  ///
  /// In en, this message translates to:
  /// **'Baker'**
  String get jobBaker;

  /// No description provided for @toyBall.
  ///
  /// In en, this message translates to:
  /// **'Ball'**
  String get toyBall;

  /// No description provided for @toyTeddyBear.
  ///
  /// In en, this message translates to:
  /// **'Teddy'**
  String get toyTeddyBear;

  /// No description provided for @toyBuildingBlock.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get toyBuildingBlock;

  /// No description provided for @toyCar.
  ///
  /// In en, this message translates to:
  /// **'Toy car'**
  String get toyCar;

  /// No description provided for @toyDoll.
  ///
  /// In en, this message translates to:
  /// **'Doll'**
  String get toyDoll;

  /// No description provided for @toyPuzzle.
  ///
  /// In en, this message translates to:
  /// **'Puzzle'**
  String get toyPuzzle;

  /// No description provided for @toyKite.
  ///
  /// In en, this message translates to:
  /// **'Kite'**
  String get toyKite;

  /// No description provided for @toyDrum.
  ///
  /// In en, this message translates to:
  /// **'Drum'**
  String get toyDrum;

  /// No description provided for @toyYoyo.
  ///
  /// In en, this message translates to:
  /// **'Yo-yo'**
  String get toyYoyo;

  /// No description provided for @toyRobot.
  ///
  /// In en, this message translates to:
  /// **'Robot'**
  String get toyRobot;

  /// No description provided for @toyBalloon.
  ///
  /// In en, this message translates to:
  /// **'Balloon'**
  String get toyBalloon;

  /// No description provided for @toySpinningTop.
  ///
  /// In en, this message translates to:
  /// **'Top'**
  String get toySpinningTop;

  /// No description provided for @toyJumpRope.
  ///
  /// In en, this message translates to:
  /// **'Jump rope'**
  String get toyJumpRope;

  /// No description provided for @toyXylophone.
  ///
  /// In en, this message translates to:
  /// **'Xylophone'**
  String get toyXylophone;

  /// No description provided for @toyTrain.
  ///
  /// In en, this message translates to:
  /// **'Toy train'**
  String get toyTrain;

  /// No description provided for @categoryEmotions.
  ///
  /// In en, this message translates to:
  /// **'Feelings'**
  String get categoryEmotions;

  /// No description provided for @categoryBody.
  ///
  /// In en, this message translates to:
  /// **'Body'**
  String get categoryBody;

  /// No description provided for @categoryClothes.
  ///
  /// In en, this message translates to:
  /// **'Clothes'**
  String get categoryClothes;

  /// No description provided for @categoryCare.
  ///
  /// In en, this message translates to:
  /// **'Care'**
  String get categoryCare;

  /// No description provided for @categoryHousehold.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get categoryHousehold;

  /// No description provided for @categoryMeals.
  ///
  /// In en, this message translates to:
  /// **'Meals'**
  String get categoryMeals;

  /// No description provided for @categoryPeople.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get categoryPeople;

  /// No description provided for @categoryPlaces.
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get categoryPlaces;

  /// No description provided for @categoryWeather.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get categoryWeather;

  /// No description provided for @categoryActions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get categoryActions;

  /// No description provided for @categoryNumbers.
  ///
  /// In en, this message translates to:
  /// **'Numbers'**
  String get categoryNumbers;

  /// No description provided for @categoryAlphabet.
  ///
  /// In en, this message translates to:
  /// **'Alphabet'**
  String get categoryAlphabet;

  /// No description provided for @emotionHappy.
  ///
  /// In en, this message translates to:
  /// **'Happy'**
  String get emotionHappy;

  /// No description provided for @emotionSad.
  ///
  /// In en, this message translates to:
  /// **'Sad'**
  String get emotionSad;

  /// No description provided for @emotionAngry.
  ///
  /// In en, this message translates to:
  /// **'Angry'**
  String get emotionAngry;

  /// No description provided for @emotionScared.
  ///
  /// In en, this message translates to:
  /// **'Scared'**
  String get emotionScared;

  /// No description provided for @emotionTired.
  ///
  /// In en, this message translates to:
  /// **'Tired'**
  String get emotionTired;

  /// No description provided for @emotionSurprised.
  ///
  /// In en, this message translates to:
  /// **'Surprised'**
  String get emotionSurprised;

  /// No description provided for @emotionCalm.
  ///
  /// In en, this message translates to:
  /// **'Calm'**
  String get emotionCalm;

  /// No description provided for @emotionExcited.
  ///
  /// In en, this message translates to:
  /// **'Excited'**
  String get emotionExcited;

  /// No description provided for @emotionProud.
  ///
  /// In en, this message translates to:
  /// **'Proud'**
  String get emotionProud;

  /// No description provided for @emotionShy.
  ///
  /// In en, this message translates to:
  /// **'Shy'**
  String get emotionShy;

  /// No description provided for @emotionSick.
  ///
  /// In en, this message translates to:
  /// **'Sick'**
  String get emotionSick;

  /// No description provided for @emotionHungry.
  ///
  /// In en, this message translates to:
  /// **'Hungry'**
  String get emotionHungry;

  /// No description provided for @emotionLove.
  ///
  /// In en, this message translates to:
  /// **'Love'**
  String get emotionLove;

  /// No description provided for @emotionConfused.
  ///
  /// In en, this message translates to:
  /// **'Confused'**
  String get emotionConfused;

  /// No description provided for @emotionSleepy.
  ///
  /// In en, this message translates to:
  /// **'Sleepy'**
  String get emotionSleepy;

  /// No description provided for @bodyHead.
  ///
  /// In en, this message translates to:
  /// **'Head'**
  String get bodyHead;

  /// No description provided for @bodyEye.
  ///
  /// In en, this message translates to:
  /// **'Eye'**
  String get bodyEye;

  /// No description provided for @bodyEar.
  ///
  /// In en, this message translates to:
  /// **'Ear'**
  String get bodyEar;

  /// No description provided for @bodyNose.
  ///
  /// In en, this message translates to:
  /// **'Nose'**
  String get bodyNose;

  /// No description provided for @bodyMouth.
  ///
  /// In en, this message translates to:
  /// **'Mouth'**
  String get bodyMouth;

  /// No description provided for @bodyHand.
  ///
  /// In en, this message translates to:
  /// **'Hand'**
  String get bodyHand;

  /// No description provided for @bodyFoot.
  ///
  /// In en, this message translates to:
  /// **'Foot'**
  String get bodyFoot;

  /// No description provided for @bodyArm.
  ///
  /// In en, this message translates to:
  /// **'Arm'**
  String get bodyArm;

  /// No description provided for @bodyLeg.
  ///
  /// In en, this message translates to:
  /// **'Leg'**
  String get bodyLeg;

  /// No description provided for @bodyHair.
  ///
  /// In en, this message translates to:
  /// **'Hair'**
  String get bodyHair;

  /// No description provided for @bodyBelly.
  ///
  /// In en, this message translates to:
  /// **'Belly'**
  String get bodyBelly;

  /// No description provided for @bodyTooth.
  ///
  /// In en, this message translates to:
  /// **'Tooth'**
  String get bodyTooth;

  /// No description provided for @bodyFinger.
  ///
  /// In en, this message translates to:
  /// **'Finger'**
  String get bodyFinger;

  /// No description provided for @bodyNeck.
  ///
  /// In en, this message translates to:
  /// **'Neck'**
  String get bodyNeck;

  /// No description provided for @bodyBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get bodyBack;

  /// No description provided for @clothTshirt.
  ///
  /// In en, this message translates to:
  /// **'T-shirt'**
  String get clothTshirt;

  /// No description provided for @clothPants.
  ///
  /// In en, this message translates to:
  /// **'Pants'**
  String get clothPants;

  /// No description provided for @clothDress.
  ///
  /// In en, this message translates to:
  /// **'Dress'**
  String get clothDress;

  /// No description provided for @clothSocks.
  ///
  /// In en, this message translates to:
  /// **'Socks'**
  String get clothSocks;

  /// No description provided for @clothShoes.
  ///
  /// In en, this message translates to:
  /// **'Shoes'**
  String get clothShoes;

  /// No description provided for @clothHat.
  ///
  /// In en, this message translates to:
  /// **'Hat'**
  String get clothHat;

  /// No description provided for @clothCoat.
  ///
  /// In en, this message translates to:
  /// **'Coat'**
  String get clothCoat;

  /// No description provided for @clothPajamas.
  ///
  /// In en, this message translates to:
  /// **'Pajamas'**
  String get clothPajamas;

  /// No description provided for @clothSkirt.
  ///
  /// In en, this message translates to:
  /// **'Skirt'**
  String get clothSkirt;

  /// No description provided for @clothGloves.
  ///
  /// In en, this message translates to:
  /// **'Gloves'**
  String get clothGloves;

  /// No description provided for @clothScarf.
  ///
  /// In en, this message translates to:
  /// **'Scarf'**
  String get clothScarf;

  /// No description provided for @clothUndershirt.
  ///
  /// In en, this message translates to:
  /// **'Undershirt'**
  String get clothUndershirt;

  /// No description provided for @clothBoots.
  ///
  /// In en, this message translates to:
  /// **'Boots'**
  String get clothBoots;

  /// No description provided for @clothSweater.
  ///
  /// In en, this message translates to:
  /// **'Sweater'**
  String get clothSweater;

  /// No description provided for @clothRaincoat.
  ///
  /// In en, this message translates to:
  /// **'Raincoat'**
  String get clothRaincoat;

  /// No description provided for @careToothbrush.
  ///
  /// In en, this message translates to:
  /// **'Toothbrush'**
  String get careToothbrush;

  /// No description provided for @careToothpaste.
  ///
  /// In en, this message translates to:
  /// **'Toothpaste'**
  String get careToothpaste;

  /// No description provided for @careSoap.
  ///
  /// In en, this message translates to:
  /// **'Soap'**
  String get careSoap;

  /// No description provided for @careTowel.
  ///
  /// In en, this message translates to:
  /// **'Towel'**
  String get careTowel;

  /// No description provided for @careComb.
  ///
  /// In en, this message translates to:
  /// **'Comb'**
  String get careComb;

  /// No description provided for @careShampoo.
  ///
  /// In en, this message translates to:
  /// **'Shampoo'**
  String get careShampoo;

  /// No description provided for @careToilet.
  ///
  /// In en, this message translates to:
  /// **'Toilet'**
  String get careToilet;

  /// No description provided for @careBath.
  ///
  /// In en, this message translates to:
  /// **'Bath'**
  String get careBath;

  /// No description provided for @careTissue.
  ///
  /// In en, this message translates to:
  /// **'Tissue'**
  String get careTissue;

  /// No description provided for @careSponge.
  ///
  /// In en, this message translates to:
  /// **'Sponge'**
  String get careSponge;

  /// No description provided for @careHairbrush.
  ///
  /// In en, this message translates to:
  /// **'Hairbrush'**
  String get careHairbrush;

  /// No description provided for @careSink.
  ///
  /// In en, this message translates to:
  /// **'Sink'**
  String get careSink;

  /// No description provided for @careLotion.
  ///
  /// In en, this message translates to:
  /// **'Lotion'**
  String get careLotion;

  /// No description provided for @careBandage.
  ///
  /// In en, this message translates to:
  /// **'Bandage'**
  String get careBandage;

  /// No description provided for @careWipes.
  ///
  /// In en, this message translates to:
  /// **'Wipes'**
  String get careWipes;

  /// No description provided for @houseTable.
  ///
  /// In en, this message translates to:
  /// **'Table'**
  String get houseTable;

  /// No description provided for @houseChair.
  ///
  /// In en, this message translates to:
  /// **'Chair'**
  String get houseChair;

  /// No description provided for @houseBed.
  ///
  /// In en, this message translates to:
  /// **'Bed'**
  String get houseBed;

  /// No description provided for @houseLamp.
  ///
  /// In en, this message translates to:
  /// **'Lamp'**
  String get houseLamp;

  /// No description provided for @houseDoor.
  ///
  /// In en, this message translates to:
  /// **'Door'**
  String get houseDoor;

  /// No description provided for @houseWindow.
  ///
  /// In en, this message translates to:
  /// **'Window'**
  String get houseWindow;

  /// No description provided for @houseCup.
  ///
  /// In en, this message translates to:
  /// **'Cup'**
  String get houseCup;

  /// No description provided for @housePlate.
  ///
  /// In en, this message translates to:
  /// **'Plate'**
  String get housePlate;

  /// No description provided for @houseSpoon.
  ///
  /// In en, this message translates to:
  /// **'Spoon'**
  String get houseSpoon;

  /// No description provided for @houseFork.
  ///
  /// In en, this message translates to:
  /// **'Fork'**
  String get houseFork;

  /// No description provided for @housePillow.
  ///
  /// In en, this message translates to:
  /// **'Pillow'**
  String get housePillow;

  /// No description provided for @houseClock.
  ///
  /// In en, this message translates to:
  /// **'Clock'**
  String get houseClock;

  /// No description provided for @houseSofa.
  ///
  /// In en, this message translates to:
  /// **'Sofa'**
  String get houseSofa;

  /// No description provided for @houseKey.
  ///
  /// In en, this message translates to:
  /// **'Key'**
  String get houseKey;

  /// No description provided for @housePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get housePhone;

  /// No description provided for @mealBread.
  ///
  /// In en, this message translates to:
  /// **'Bread'**
  String get mealBread;

  /// No description provided for @mealMilk.
  ///
  /// In en, this message translates to:
  /// **'Milk'**
  String get mealMilk;

  /// No description provided for @mealEgg.
  ///
  /// In en, this message translates to:
  /// **'Egg'**
  String get mealEgg;

  /// No description provided for @mealSoup.
  ///
  /// In en, this message translates to:
  /// **'Soup'**
  String get mealSoup;

  /// No description provided for @mealPasta.
  ///
  /// In en, this message translates to:
  /// **'Pasta'**
  String get mealPasta;

  /// No description provided for @mealRice.
  ///
  /// In en, this message translates to:
  /// **'Rice'**
  String get mealRice;

  /// No description provided for @mealCheese.
  ///
  /// In en, this message translates to:
  /// **'Cheese'**
  String get mealCheese;

  /// No description provided for @mealChicken.
  ///
  /// In en, this message translates to:
  /// **'Chicken'**
  String get mealChicken;

  /// No description provided for @mealWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get mealWater;

  /// No description provided for @mealJuice.
  ///
  /// In en, this message translates to:
  /// **'Juice'**
  String get mealJuice;

  /// No description provided for @mealYogurt.
  ///
  /// In en, this message translates to:
  /// **'Yogurt'**
  String get mealYogurt;

  /// No description provided for @mealSandwich.
  ///
  /// In en, this message translates to:
  /// **'Sandwich'**
  String get mealSandwich;

  /// No description provided for @mealCookie.
  ///
  /// In en, this message translates to:
  /// **'Cookie'**
  String get mealCookie;

  /// No description provided for @mealCereal.
  ///
  /// In en, this message translates to:
  /// **'Cereal'**
  String get mealCereal;

  /// No description provided for @mealPizza.
  ///
  /// In en, this message translates to:
  /// **'Pizza'**
  String get mealPizza;

  /// No description provided for @personMom.
  ///
  /// In en, this message translates to:
  /// **'Mom'**
  String get personMom;

  /// No description provided for @personDad.
  ///
  /// In en, this message translates to:
  /// **'Dad'**
  String get personDad;

  /// No description provided for @personSister.
  ///
  /// In en, this message translates to:
  /// **'Sister'**
  String get personSister;

  /// No description provided for @personBrother.
  ///
  /// In en, this message translates to:
  /// **'Brother'**
  String get personBrother;

  /// No description provided for @personBaby.
  ///
  /// In en, this message translates to:
  /// **'Baby'**
  String get personBaby;

  /// No description provided for @personGrandma.
  ///
  /// In en, this message translates to:
  /// **'Grandma'**
  String get personGrandma;

  /// No description provided for @personGrandpa.
  ///
  /// In en, this message translates to:
  /// **'Grandpa'**
  String get personGrandpa;

  /// No description provided for @personFriend.
  ///
  /// In en, this message translates to:
  /// **'Friend'**
  String get personFriend;

  /// No description provided for @personBoy.
  ///
  /// In en, this message translates to:
  /// **'Boy'**
  String get personBoy;

  /// No description provided for @personGirl.
  ///
  /// In en, this message translates to:
  /// **'Girl'**
  String get personGirl;

  /// No description provided for @personFamily.
  ///
  /// In en, this message translates to:
  /// **'Family'**
  String get personFamily;

  /// No description provided for @personMe.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get personMe;

  /// No description provided for @personTeacher.
  ///
  /// In en, this message translates to:
  /// **'Teacher'**
  String get personTeacher;

  /// No description provided for @personNeighbor.
  ///
  /// In en, this message translates to:
  /// **'Neighbor'**
  String get personNeighbor;

  /// No description provided for @personChild.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get personChild;

  /// No description provided for @placeHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get placeHome;

  /// No description provided for @placeSchool.
  ///
  /// In en, this message translates to:
  /// **'School'**
  String get placeSchool;

  /// No description provided for @placePark.
  ///
  /// In en, this message translates to:
  /// **'Park'**
  String get placePark;

  /// No description provided for @placeStore.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get placeStore;

  /// No description provided for @placeHospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get placeHospital;

  /// No description provided for @placeToilet.
  ///
  /// In en, this message translates to:
  /// **'Restroom'**
  String get placeToilet;

  /// No description provided for @placePlayground.
  ///
  /// In en, this message translates to:
  /// **'Playground'**
  String get placePlayground;

  /// No description provided for @placeLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get placeLibrary;

  /// No description provided for @placeRestaurant.
  ///
  /// In en, this message translates to:
  /// **'Restaurant'**
  String get placeRestaurant;

  /// No description provided for @placeBeach.
  ///
  /// In en, this message translates to:
  /// **'Beach'**
  String get placeBeach;

  /// No description provided for @placeZoo.
  ///
  /// In en, this message translates to:
  /// **'Zoo'**
  String get placeZoo;

  /// No description provided for @placeFarm.
  ///
  /// In en, this message translates to:
  /// **'Farm'**
  String get placeFarm;

  /// No description provided for @placeBusStop.
  ///
  /// In en, this message translates to:
  /// **'Bus stop'**
  String get placeBusStop;

  /// No description provided for @placePool.
  ///
  /// In en, this message translates to:
  /// **'Pool'**
  String get placePool;

  /// No description provided for @placePharmacy.
  ///
  /// In en, this message translates to:
  /// **'Pharmacy'**
  String get placePharmacy;

  /// No description provided for @weatherSunny.
  ///
  /// In en, this message translates to:
  /// **'Sunny'**
  String get weatherSunny;

  /// No description provided for @weatherRainy.
  ///
  /// In en, this message translates to:
  /// **'Rainy'**
  String get weatherRainy;

  /// No description provided for @weatherCloudy.
  ///
  /// In en, this message translates to:
  /// **'Cloudy'**
  String get weatherCloudy;

  /// No description provided for @weatherSnowy.
  ///
  /// In en, this message translates to:
  /// **'Snowy'**
  String get weatherSnowy;

  /// No description provided for @weatherWindy.
  ///
  /// In en, this message translates to:
  /// **'Windy'**
  String get weatherWindy;

  /// No description provided for @weatherStormy.
  ///
  /// In en, this message translates to:
  /// **'Stormy'**
  String get weatherStormy;

  /// No description provided for @weatherRainbow.
  ///
  /// In en, this message translates to:
  /// **'Rainbow'**
  String get weatherRainbow;

  /// No description provided for @weatherHot.
  ///
  /// In en, this message translates to:
  /// **'Hot'**
  String get weatherHot;

  /// No description provided for @weatherCold.
  ///
  /// In en, this message translates to:
  /// **'Cold'**
  String get weatherCold;

  /// No description provided for @weatherFoggy.
  ///
  /// In en, this message translates to:
  /// **'Foggy'**
  String get weatherFoggy;

  /// No description provided for @weatherMoon.
  ///
  /// In en, this message translates to:
  /// **'Moon'**
  String get weatherMoon;

  /// No description provided for @weatherStars.
  ///
  /// In en, this message translates to:
  /// **'Stars'**
  String get weatherStars;

  /// No description provided for @weatherSunrise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get weatherSunrise;

  /// No description provided for @weatherLightning.
  ///
  /// In en, this message translates to:
  /// **'Lightning'**
  String get weatherLightning;

  /// No description provided for @weatherUmbrella.
  ///
  /// In en, this message translates to:
  /// **'Umbrella'**
  String get weatherUmbrella;

  /// No description provided for @actionEat.
  ///
  /// In en, this message translates to:
  /// **'Eat'**
  String get actionEat;

  /// No description provided for @actionDrink.
  ///
  /// In en, this message translates to:
  /// **'Drink'**
  String get actionDrink;

  /// No description provided for @actionSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get actionSleep;

  /// No description provided for @actionWashHands.
  ///
  /// In en, this message translates to:
  /// **'Wash'**
  String get actionWashHands;

  /// No description provided for @actionBrushTeeth.
  ///
  /// In en, this message translates to:
  /// **'Brush'**
  String get actionBrushTeeth;

  /// No description provided for @actionDress.
  ///
  /// In en, this message translates to:
  /// **'Dress'**
  String get actionDress;

  /// No description provided for @actionPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get actionPlay;

  /// No description provided for @actionWalk.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get actionWalk;

  /// No description provided for @actionSit.
  ///
  /// In en, this message translates to:
  /// **'Sit'**
  String get actionSit;

  /// No description provided for @actionRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get actionRead;

  /// No description provided for @actionWrite.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get actionWrite;

  /// No description provided for @actionHug.
  ///
  /// In en, this message translates to:
  /// **'Hug'**
  String get actionHug;

  /// No description provided for @actionWave.
  ///
  /// In en, this message translates to:
  /// **'Wave'**
  String get actionWave;

  /// No description provided for @actionListen.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get actionListen;

  /// No description provided for @actionHelp.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get actionHelp;

  /// No description provided for @number1.
  ///
  /// In en, this message translates to:
  /// **'1'**
  String get number1;

  /// No description provided for @number2.
  ///
  /// In en, this message translates to:
  /// **'2'**
  String get number2;

  /// No description provided for @number3.
  ///
  /// In en, this message translates to:
  /// **'3'**
  String get number3;

  /// No description provided for @number4.
  ///
  /// In en, this message translates to:
  /// **'4'**
  String get number4;

  /// No description provided for @number5.
  ///
  /// In en, this message translates to:
  /// **'5'**
  String get number5;

  /// No description provided for @number6.
  ///
  /// In en, this message translates to:
  /// **'6'**
  String get number6;

  /// No description provided for @number7.
  ///
  /// In en, this message translates to:
  /// **'7'**
  String get number7;

  /// No description provided for @number8.
  ///
  /// In en, this message translates to:
  /// **'8'**
  String get number8;

  /// No description provided for @number9.
  ///
  /// In en, this message translates to:
  /// **'9'**
  String get number9;

  /// No description provided for @number10.
  ///
  /// In en, this message translates to:
  /// **'10'**
  String get number10;

  /// No description provided for @number11.
  ///
  /// In en, this message translates to:
  /// **'11'**
  String get number11;

  /// No description provided for @number12.
  ///
  /// In en, this message translates to:
  /// **'12'**
  String get number12;

  /// No description provided for @number13.
  ///
  /// In en, this message translates to:
  /// **'13'**
  String get number13;

  /// No description provided for @number14.
  ///
  /// In en, this message translates to:
  /// **'14'**
  String get number14;

  /// No description provided for @number15.
  ///
  /// In en, this message translates to:
  /// **'15'**
  String get number15;

  /// No description provided for @letterA.
  ///
  /// In en, this message translates to:
  /// **'A'**
  String get letterA;

  /// No description provided for @letterB.
  ///
  /// In en, this message translates to:
  /// **'B'**
  String get letterB;

  /// No description provided for @letterC.
  ///
  /// In en, this message translates to:
  /// **'C'**
  String get letterC;

  /// No description provided for @letterD.
  ///
  /// In en, this message translates to:
  /// **'D'**
  String get letterD;

  /// No description provided for @letterE.
  ///
  /// In en, this message translates to:
  /// **'E'**
  String get letterE;

  /// No description provided for @letterF.
  ///
  /// In en, this message translates to:
  /// **'F'**
  String get letterF;

  /// No description provided for @letterG.
  ///
  /// In en, this message translates to:
  /// **'G'**
  String get letterG;

  /// No description provided for @letterH.
  ///
  /// In en, this message translates to:
  /// **'H'**
  String get letterH;

  /// No description provided for @letterI.
  ///
  /// In en, this message translates to:
  /// **'I'**
  String get letterI;

  /// No description provided for @letterJ.
  ///
  /// In en, this message translates to:
  /// **'J'**
  String get letterJ;

  /// No description provided for @letterK.
  ///
  /// In en, this message translates to:
  /// **'K'**
  String get letterK;

  /// No description provided for @letterL.
  ///
  /// In en, this message translates to:
  /// **'L'**
  String get letterL;

  /// No description provided for @letterM.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get letterM;

  /// No description provided for @letterN.
  ///
  /// In en, this message translates to:
  /// **'N'**
  String get letterN;

  /// No description provided for @letterO.
  ///
  /// In en, this message translates to:
  /// **'O'**
  String get letterO;

  /// No description provided for @letterP.
  ///
  /// In en, this message translates to:
  /// **'P'**
  String get letterP;

  /// No description provided for @letterQ.
  ///
  /// In en, this message translates to:
  /// **'Q'**
  String get letterQ;

  /// No description provided for @letterR.
  ///
  /// In en, this message translates to:
  /// **'R'**
  String get letterR;

  /// No description provided for @letterS.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get letterS;

  /// No description provided for @letterT.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get letterT;

  /// No description provided for @letterU.
  ///
  /// In en, this message translates to:
  /// **'U'**
  String get letterU;

  /// No description provided for @letterV.
  ///
  /// In en, this message translates to:
  /// **'V'**
  String get letterV;

  /// No description provided for @letterW.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get letterW;

  /// No description provided for @letterX.
  ///
  /// In en, this message translates to:
  /// **'X'**
  String get letterX;

  /// No description provided for @letterY.
  ///
  /// In en, this message translates to:
  /// **'Y'**
  String get letterY;

  /// No description provided for @letterZ.
  ///
  /// In en, this message translates to:
  /// **'Z'**
  String get letterZ;

  /// No description provided for @categoryInsects.
  ///
  /// In en, this message translates to:
  /// **'Bugs'**
  String get categoryInsects;

  /// No description provided for @bugLadybug.
  ///
  /// In en, this message translates to:
  /// **'Ladybug'**
  String get bugLadybug;

  /// No description provided for @bugBee.
  ///
  /// In en, this message translates to:
  /// **'Bee'**
  String get bugBee;

  /// No description provided for @bugAnt.
  ///
  /// In en, this message translates to:
  /// **'Ant'**
  String get bugAnt;

  /// No description provided for @bugSnail.
  ///
  /// In en, this message translates to:
  /// **'Snail'**
  String get bugSnail;

  /// No description provided for @bugGrasshopper.
  ///
  /// In en, this message translates to:
  /// **'Grasshopper'**
  String get bugGrasshopper;

  /// No description provided for @bugFirefly.
  ///
  /// In en, this message translates to:
  /// **'Firefly'**
  String get bugFirefly;

  /// No description provided for @bugDragonfly.
  ///
  /// In en, this message translates to:
  /// **'Dragonfly'**
  String get bugDragonfly;

  /// No description provided for @bugCaterpillar.
  ///
  /// In en, this message translates to:
  /// **'Caterpillar'**
  String get bugCaterpillar;

  /// No description provided for @bugBeetle.
  ///
  /// In en, this message translates to:
  /// **'Beetle'**
  String get bugBeetle;

  /// No description provided for @bugSpider.
  ///
  /// In en, this message translates to:
  /// **'Spider'**
  String get bugSpider;

  /// No description provided for @bugWorm.
  ///
  /// In en, this message translates to:
  /// **'Worm'**
  String get bugWorm;

  /// No description provided for @bugMosquito.
  ///
  /// In en, this message translates to:
  /// **'Mosquito'**
  String get bugMosquito;

  /// No description provided for @bugCricket.
  ///
  /// In en, this message translates to:
  /// **'Cricket'**
  String get bugCricket;

  /// No description provided for @bugMoth.
  ///
  /// In en, this message translates to:
  /// **'Moth'**
  String get bugMoth;

  /// No description provided for @bugLadyfly.
  ///
  /// In en, this message translates to:
  /// **'Hoverfly'**
  String get bugLadyfly;

  /// No description provided for @categorySea.
  ///
  /// In en, this message translates to:
  /// **'Sea'**
  String get categorySea;

  /// No description provided for @seaWhale.
  ///
  /// In en, this message translates to:
  /// **'Whale'**
  String get seaWhale;

  /// No description provided for @seaDolphin.
  ///
  /// In en, this message translates to:
  /// **'Dolphin'**
  String get seaDolphin;

  /// No description provided for @seaShark.
  ///
  /// In en, this message translates to:
  /// **'Shark'**
  String get seaShark;

  /// No description provided for @seaOctopus.
  ///
  /// In en, this message translates to:
  /// **'Octopus'**
  String get seaOctopus;

  /// No description provided for @seaStarfish.
  ///
  /// In en, this message translates to:
  /// **'Starfish'**
  String get seaStarfish;

  /// No description provided for @seaCrab.
  ///
  /// In en, this message translates to:
  /// **'Crab'**
  String get seaCrab;

  /// No description provided for @seaSeahorse.
  ///
  /// In en, this message translates to:
  /// **'Seahorse'**
  String get seaSeahorse;

  /// No description provided for @seaJellyfish.
  ///
  /// In en, this message translates to:
  /// **'Jellyfish'**
  String get seaJellyfish;

  /// No description provided for @seaClownfish.
  ///
  /// In en, this message translates to:
  /// **'Clownfish'**
  String get seaClownfish;

  /// No description provided for @seaSeal.
  ///
  /// In en, this message translates to:
  /// **'Seal'**
  String get seaSeal;

  /// No description provided for @seaRay.
  ///
  /// In en, this message translates to:
  /// **'Ray'**
  String get seaRay;

  /// No description provided for @seaLobster.
  ///
  /// In en, this message translates to:
  /// **'Lobster'**
  String get seaLobster;

  /// No description provided for @seaCoral.
  ///
  /// In en, this message translates to:
  /// **'Coral'**
  String get seaCoral;

  /// No description provided for @seaShell.
  ///
  /// In en, this message translates to:
  /// **'Shell'**
  String get seaShell;

  /// No description provided for @seaPenguin.
  ///
  /// In en, this message translates to:
  /// **'Penguin'**
  String get seaPenguin;

  /// No description provided for @categoryFlowers.
  ///
  /// In en, this message translates to:
  /// **'Flowers'**
  String get categoryFlowers;

  /// No description provided for @flowerRose.
  ///
  /// In en, this message translates to:
  /// **'Rose'**
  String get flowerRose;

  /// No description provided for @flowerDaisy.
  ///
  /// In en, this message translates to:
  /// **'Daisy'**
  String get flowerDaisy;

  /// No description provided for @flowerTulip.
  ///
  /// In en, this message translates to:
  /// **'Tulip'**
  String get flowerTulip;

  /// No description provided for @flowerSunflower.
  ///
  /// In en, this message translates to:
  /// **'Sunflower'**
  String get flowerSunflower;

  /// No description provided for @flowerLily.
  ///
  /// In en, this message translates to:
  /// **'Lily'**
  String get flowerLily;

  /// No description provided for @flowerLavender.
  ///
  /// In en, this message translates to:
  /// **'Lavender'**
  String get flowerLavender;

  /// No description provided for @flowerOrchid.
  ///
  /// In en, this message translates to:
  /// **'Orchid'**
  String get flowerOrchid;

  /// No description provided for @flowerDandelion.
  ///
  /// In en, this message translates to:
  /// **'Dandelion'**
  String get flowerDandelion;

  /// No description provided for @flowerPoppy.
  ///
  /// In en, this message translates to:
  /// **'Poppy'**
  String get flowerPoppy;

  /// No description provided for @flowerCarnation.
  ///
  /// In en, this message translates to:
  /// **'Carnation'**
  String get flowerCarnation;

  /// No description provided for @flowerLotus.
  ///
  /// In en, this message translates to:
  /// **'Lotus'**
  String get flowerLotus;

  /// No description provided for @flowerBlossom.
  ///
  /// In en, this message translates to:
  /// **'Blossom'**
  String get flowerBlossom;

  /// No description provided for @flowerHibiscus.
  ///
  /// In en, this message translates to:
  /// **'Hibiscus'**
  String get flowerHibiscus;

  /// No description provided for @flowerViolet.
  ///
  /// In en, this message translates to:
  /// **'Violet'**
  String get flowerViolet;

  /// No description provided for @flowerBluebell.
  ///
  /// In en, this message translates to:
  /// **'Bluebell'**
  String get flowerBluebell;

  /// No description provided for @categoryInstruments.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get categoryInstruments;

  /// No description provided for @musicPiano.
  ///
  /// In en, this message translates to:
  /// **'Piano'**
  String get musicPiano;

  /// No description provided for @musicGuitar.
  ///
  /// In en, this message translates to:
  /// **'Guitar'**
  String get musicGuitar;

  /// No description provided for @musicViolin.
  ///
  /// In en, this message translates to:
  /// **'Violin'**
  String get musicViolin;

  /// No description provided for @musicFlute.
  ///
  /// In en, this message translates to:
  /// **'Flute'**
  String get musicFlute;

  /// No description provided for @musicDrum.
  ///
  /// In en, this message translates to:
  /// **'Drum'**
  String get musicDrum;

  /// No description provided for @musicTrumpet.
  ///
  /// In en, this message translates to:
  /// **'Trumpet'**
  String get musicTrumpet;

  /// No description provided for @musicHarp.
  ///
  /// In en, this message translates to:
  /// **'Harp'**
  String get musicHarp;

  /// No description provided for @musicSaxophone.
  ///
  /// In en, this message translates to:
  /// **'Saxophone'**
  String get musicSaxophone;

  /// No description provided for @musicTriangle.
  ///
  /// In en, this message translates to:
  /// **'Triangle'**
  String get musicTriangle;

  /// No description provided for @musicTambourine.
  ///
  /// In en, this message translates to:
  /// **'Tambourine'**
  String get musicTambourine;

  /// No description provided for @musicAccordion.
  ///
  /// In en, this message translates to:
  /// **'Accordion'**
  String get musicAccordion;

  /// No description provided for @musicUkulele.
  ///
  /// In en, this message translates to:
  /// **'Ukulele'**
  String get musicUkulele;

  /// No description provided for @musicBell.
  ///
  /// In en, this message translates to:
  /// **'Bell'**
  String get musicBell;

  /// No description provided for @musicRecorder.
  ///
  /// In en, this message translates to:
  /// **'Recorder'**
  String get musicRecorder;

  /// No description provided for @musicMaracas.
  ///
  /// In en, this message translates to:
  /// **'Maracas'**
  String get musicMaracas;

  /// No description provided for @categorySpace.
  ///
  /// In en, this message translates to:
  /// **'Space'**
  String get categorySpace;

  /// No description provided for @spaceSun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get spaceSun;

  /// No description provided for @spaceMoon.
  ///
  /// In en, this message translates to:
  /// **'Moon'**
  String get spaceMoon;

  /// No description provided for @spaceStar.
  ///
  /// In en, this message translates to:
  /// **'Star'**
  String get spaceStar;

  /// No description provided for @spaceEarth.
  ///
  /// In en, this message translates to:
  /// **'Earth'**
  String get spaceEarth;

  /// No description provided for @spaceMars.
  ///
  /// In en, this message translates to:
  /// **'Mars'**
  String get spaceMars;

  /// No description provided for @spaceSaturn.
  ///
  /// In en, this message translates to:
  /// **'Saturn'**
  String get spaceSaturn;

  /// No description provided for @spaceRocket.
  ///
  /// In en, this message translates to:
  /// **'Rocket'**
  String get spaceRocket;

  /// No description provided for @spaceComet.
  ///
  /// In en, this message translates to:
  /// **'Comet'**
  String get spaceComet;

  /// No description provided for @spaceAlien.
  ///
  /// In en, this message translates to:
  /// **'Alien'**
  String get spaceAlien;

  /// No description provided for @spaceSatellite.
  ///
  /// In en, this message translates to:
  /// **'Satellite'**
  String get spaceSatellite;

  /// No description provided for @spaceTelescope.
  ///
  /// In en, this message translates to:
  /// **'Telescope'**
  String get spaceTelescope;

  /// No description provided for @spaceGalaxy.
  ///
  /// In en, this message translates to:
  /// **'Galaxy'**
  String get spaceGalaxy;

  /// No description provided for @spaceUfo.
  ///
  /// In en, this message translates to:
  /// **'UFO'**
  String get spaceUfo;

  /// No description provided for @spaceMeteor.
  ///
  /// In en, this message translates to:
  /// **'Meteor'**
  String get spaceMeteor;

  /// No description provided for @spacePlanet.
  ///
  /// In en, this message translates to:
  /// **'Planet'**
  String get spacePlanet;

  /// No description provided for @categoryDinosaurs.
  ///
  /// In en, this message translates to:
  /// **'Dinos'**
  String get categoryDinosaurs;

  /// No description provided for @dinoTrex.
  ///
  /// In en, this message translates to:
  /// **'T-Rex'**
  String get dinoTrex;

  /// No description provided for @dinoTriceratops.
  ///
  /// In en, this message translates to:
  /// **'Triceratops'**
  String get dinoTriceratops;

  /// No description provided for @dinoStegosaurus.
  ///
  /// In en, this message translates to:
  /// **'Stegosaurus'**
  String get dinoStegosaurus;

  /// No description provided for @dinoBrachiosaurus.
  ///
  /// In en, this message translates to:
  /// **'Long-neck'**
  String get dinoBrachiosaurus;

  /// No description provided for @dinoPterodactyl.
  ///
  /// In en, this message translates to:
  /// **'Pterosaur'**
  String get dinoPterodactyl;

  /// No description provided for @dinoVelociraptor.
  ///
  /// In en, this message translates to:
  /// **'Raptor'**
  String get dinoVelociraptor;

  /// No description provided for @dinoSpinosaurus.
  ///
  /// In en, this message translates to:
  /// **'Spinosaurus'**
  String get dinoSpinosaurus;

  /// No description provided for @dinoAnkylosaurus.
  ///
  /// In en, this message translates to:
  /// **'Ankylosaurus'**
  String get dinoAnkylosaurus;

  /// No description provided for @dinoParasaurolophus.
  ///
  /// In en, this message translates to:
  /// **'Crest dino'**
  String get dinoParasaurolophus;

  /// No description provided for @dinoEgg.
  ///
  /// In en, this message translates to:
  /// **'Dino egg'**
  String get dinoEgg;

  /// No description provided for @dinoFossil.
  ///
  /// In en, this message translates to:
  /// **'Fossil'**
  String get dinoFossil;

  /// No description provided for @dinoVolcano.
  ///
  /// In en, this message translates to:
  /// **'Volcano'**
  String get dinoVolcano;

  /// No description provided for @dinoPalm.
  ///
  /// In en, this message translates to:
  /// **'Palm tree'**
  String get dinoPalm;

  /// No description provided for @dinoNest.
  ///
  /// In en, this message translates to:
  /// **'Nest'**
  String get dinoNest;

  /// No description provided for @dinoFootprint.
  ///
  /// In en, this message translates to:
  /// **'Footprint'**
  String get dinoFootprint;

  /// No description provided for @categorySports.
  ///
  /// In en, this message translates to:
  /// **'Sports'**
  String get categorySports;

  /// No description provided for @sportSoccer.
  ///
  /// In en, this message translates to:
  /// **'Soccer'**
  String get sportSoccer;

  /// No description provided for @sportBasketball.
  ///
  /// In en, this message translates to:
  /// **'Basketball'**
  String get sportBasketball;

  /// No description provided for @sportTennis.
  ///
  /// In en, this message translates to:
  /// **'Tennis'**
  String get sportTennis;

  /// No description provided for @sportSwimming.
  ///
  /// In en, this message translates to:
  /// **'Swimming'**
  String get sportSwimming;

  /// No description provided for @sportRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get sportRunning;

  /// No description provided for @sportCycling.
  ///
  /// In en, this message translates to:
  /// **'Cycling'**
  String get sportCycling;

  /// No description provided for @sportBaseball.
  ///
  /// In en, this message translates to:
  /// **'Baseball'**
  String get sportBaseball;

  /// No description provided for @sportVolleyball.
  ///
  /// In en, this message translates to:
  /// **'Volleyball'**
  String get sportVolleyball;

  /// No description provided for @sportSkating.
  ///
  /// In en, this message translates to:
  /// **'Skating'**
  String get sportSkating;

  /// No description provided for @sportSkiing.
  ///
  /// In en, this message translates to:
  /// **'Skiing'**
  String get sportSkiing;

  /// No description provided for @sportYoga.
  ///
  /// In en, this message translates to:
  /// **'Yoga'**
  String get sportYoga;

  /// No description provided for @sportPingPong.
  ///
  /// In en, this message translates to:
  /// **'Ping-pong'**
  String get sportPingPong;

  /// No description provided for @sportGolf.
  ///
  /// In en, this message translates to:
  /// **'Golf'**
  String get sportGolf;

  /// No description provided for @sportHockey.
  ///
  /// In en, this message translates to:
  /// **'Hockey'**
  String get sportHockey;

  /// No description provided for @sportJumping.
  ///
  /// In en, this message translates to:
  /// **'Jumping'**
  String get sportJumping;

  /// No description provided for @categorySchoolItems.
  ///
  /// In en, this message translates to:
  /// **'School'**
  String get categorySchoolItems;

  /// No description provided for @schoolBag.
  ///
  /// In en, this message translates to:
  /// **'Backpack'**
  String get schoolBag;

  /// No description provided for @schoolPencil.
  ///
  /// In en, this message translates to:
  /// **'Pencil'**
  String get schoolPencil;

  /// No description provided for @schoolNotebook.
  ///
  /// In en, this message translates to:
  /// **'Notebook'**
  String get schoolNotebook;

  /// No description provided for @schoolEraser.
  ///
  /// In en, this message translates to:
  /// **'Eraser'**
  String get schoolEraser;

  /// No description provided for @schoolScissors.
  ///
  /// In en, this message translates to:
  /// **'Scissors'**
  String get schoolScissors;

  /// No description provided for @schoolRuler.
  ///
  /// In en, this message translates to:
  /// **'Ruler'**
  String get schoolRuler;

  /// No description provided for @schoolCrayon.
  ///
  /// In en, this message translates to:
  /// **'Crayon'**
  String get schoolCrayon;

  /// No description provided for @schoolGlue.
  ///
  /// In en, this message translates to:
  /// **'Glue'**
  String get schoolGlue;

  /// No description provided for @schoolSharpener.
  ///
  /// In en, this message translates to:
  /// **'Sharpener'**
  String get schoolSharpener;

  /// No description provided for @schoolDesk.
  ///
  /// In en, this message translates to:
  /// **'Desk'**
  String get schoolDesk;

  /// No description provided for @schoolBoard.
  ///
  /// In en, this message translates to:
  /// **'Board'**
  String get schoolBoard;

  /// No description provided for @schoolBook.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get schoolBook;

  /// No description provided for @schoolPaint.
  ///
  /// In en, this message translates to:
  /// **'Paint'**
  String get schoolPaint;

  /// No description provided for @schoolCalculator.
  ///
  /// In en, this message translates to:
  /// **'Calculator'**
  String get schoolCalculator;

  /// No description provided for @schoolGlobe.
  ///
  /// In en, this message translates to:
  /// **'Globe'**
  String get schoolGlobe;

  /// No description provided for @categorySeasons.
  ///
  /// In en, this message translates to:
  /// **'Seasons'**
  String get categorySeasons;

  /// No description provided for @seasonSpring.
  ///
  /// In en, this message translates to:
  /// **'Spring'**
  String get seasonSpring;

  /// No description provided for @seasonSummer.
  ///
  /// In en, this message translates to:
  /// **'Summer'**
  String get seasonSummer;

  /// No description provided for @seasonAutumn.
  ///
  /// In en, this message translates to:
  /// **'Autumn'**
  String get seasonAutumn;

  /// No description provided for @seasonWinter.
  ///
  /// In en, this message translates to:
  /// **'Winter'**
  String get seasonWinter;

  /// No description provided for @seasonLeaf.
  ///
  /// In en, this message translates to:
  /// **'Leaf'**
  String get seasonLeaf;

  /// No description provided for @seasonSnowflake.
  ///
  /// In en, this message translates to:
  /// **'Snowflake'**
  String get seasonSnowflake;

  /// No description provided for @seasonPicnic.
  ///
  /// In en, this message translates to:
  /// **'Picnic'**
  String get seasonPicnic;

  /// No description provided for @seasonBoot.
  ///
  /// In en, this message translates to:
  /// **'Rain boot'**
  String get seasonBoot;

  /// No description provided for @seasonMittem.
  ///
  /// In en, this message translates to:
  /// **'Mitten'**
  String get seasonMittem;

  /// No description provided for @seasonKite.
  ///
  /// In en, this message translates to:
  /// **'Kite day'**
  String get seasonKite;

  /// No description provided for @seasonIcicle.
  ///
  /// In en, this message translates to:
  /// **'Icicle'**
  String get seasonIcicle;

  /// No description provided for @seasonBlossomTree.
  ///
  /// In en, this message translates to:
  /// **'Bloom'**
  String get seasonBlossomTree;

  /// No description provided for @seasonHarvest.
  ///
  /// In en, this message translates to:
  /// **'Harvest'**
  String get seasonHarvest;

  /// No description provided for @seasonPuddle.
  ///
  /// In en, this message translates to:
  /// **'Puddle'**
  String get seasonPuddle;

  /// No description provided for @seasonSunhat.
  ///
  /// In en, this message translates to:
  /// **'Sun hat'**
  String get seasonSunhat;

  /// No description provided for @categoryDesserts.
  ///
  /// In en, this message translates to:
  /// **'Sweets'**
  String get categoryDesserts;

  /// No description provided for @sweetCake.
  ///
  /// In en, this message translates to:
  /// **'Cake'**
  String get sweetCake;

  /// No description provided for @sweetIceCream.
  ///
  /// In en, this message translates to:
  /// **'Ice cream'**
  String get sweetIceCream;

  /// No description provided for @sweetChocolate.
  ///
  /// In en, this message translates to:
  /// **'Chocolate'**
  String get sweetChocolate;

  /// No description provided for @sweetCookie.
  ///
  /// In en, this message translates to:
  /// **'Cookie'**
  String get sweetCookie;

  /// No description provided for @sweetWaffle.
  ///
  /// In en, this message translates to:
  /// **'Waffle'**
  String get sweetWaffle;

  /// No description provided for @sweetDonut.
  ///
  /// In en, this message translates to:
  /// **'Donut'**
  String get sweetDonut;

  /// No description provided for @sweetCupcake.
  ///
  /// In en, this message translates to:
  /// **'Cupcake'**
  String get sweetCupcake;

  /// No description provided for @sweetPudding.
  ///
  /// In en, this message translates to:
  /// **'Pudding'**
  String get sweetPudding;

  /// No description provided for @sweetMacaron.
  ///
  /// In en, this message translates to:
  /// **'Macaron'**
  String get sweetMacaron;

  /// No description provided for @sweetCandy.
  ///
  /// In en, this message translates to:
  /// **'Candy'**
  String get sweetCandy;

  /// No description provided for @sweetPie.
  ///
  /// In en, this message translates to:
  /// **'Pie'**
  String get sweetPie;

  /// No description provided for @sweetBrownie.
  ///
  /// In en, this message translates to:
  /// **'Brownie'**
  String get sweetBrownie;

  /// No description provided for @sweetLollipop.
  ///
  /// In en, this message translates to:
  /// **'Lollipop'**
  String get sweetLollipop;

  /// No description provided for @sweetPancake.
  ///
  /// In en, this message translates to:
  /// **'Pancake'**
  String get sweetPancake;

  /// No description provided for @sweetGelato.
  ///
  /// In en, this message translates to:
  /// **'Gelato'**
  String get sweetGelato;

  /// No description provided for @categoryRooms.
  ///
  /// In en, this message translates to:
  /// **'Rooms'**
  String get categoryRooms;

  /// No description provided for @roomBedroom.
  ///
  /// In en, this message translates to:
  /// **'Bedroom'**
  String get roomBedroom;

  /// No description provided for @roomKitchen.
  ///
  /// In en, this message translates to:
  /// **'Kitchen'**
  String get roomKitchen;

  /// No description provided for @roomBathroom.
  ///
  /// In en, this message translates to:
  /// **'Bathroom'**
  String get roomBathroom;

  /// No description provided for @roomLiving.
  ///
  /// In en, this message translates to:
  /// **'Living room'**
  String get roomLiving;

  /// No description provided for @roomHall.
  ///
  /// In en, this message translates to:
  /// **'Hall'**
  String get roomHall;

  /// No description provided for @roomBalcony.
  ///
  /// In en, this message translates to:
  /// **'Balcony'**
  String get roomBalcony;

  /// No description provided for @roomDining.
  ///
  /// In en, this message translates to:
  /// **'Dining room'**
  String get roomDining;

  /// No description provided for @roomKids.
  ///
  /// In en, this message translates to:
  /// **'Play room'**
  String get roomKids;

  /// No description provided for @roomStudy.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get roomStudy;

  /// No description provided for @roomGarage.
  ///
  /// In en, this message translates to:
  /// **'Garage'**
  String get roomGarage;

  /// No description provided for @roomLaundry.
  ///
  /// In en, this message translates to:
  /// **'Laundry'**
  String get roomLaundry;

  /// No description provided for @roomAttic.
  ///
  /// In en, this message translates to:
  /// **'Attic'**
  String get roomAttic;

  /// No description provided for @roomBasement.
  ///
  /// In en, this message translates to:
  /// **'Basement'**
  String get roomBasement;

  /// No description provided for @roomPorch.
  ///
  /// In en, this message translates to:
  /// **'Porch'**
  String get roomPorch;

  /// No description provided for @roomCloset.
  ///
  /// In en, this message translates to:
  /// **'Closet'**
  String get roomCloset;

  /// No description provided for @categoryAppliances.
  ///
  /// In en, this message translates to:
  /// **'Machines'**
  String get categoryAppliances;

  /// No description provided for @applFridge.
  ///
  /// In en, this message translates to:
  /// **'Fridge'**
  String get applFridge;

  /// No description provided for @applWasher.
  ///
  /// In en, this message translates to:
  /// **'Washer'**
  String get applWasher;

  /// No description provided for @applTv.
  ///
  /// In en, this message translates to:
  /// **'TV'**
  String get applTv;

  /// No description provided for @applVacuum.
  ///
  /// In en, this message translates to:
  /// **'Vacuum'**
  String get applVacuum;

  /// No description provided for @applMicrowave.
  ///
  /// In en, this message translates to:
  /// **'Microwave'**
  String get applMicrowave;

  /// No description provided for @applIron.
  ///
  /// In en, this message translates to:
  /// **'Iron'**
  String get applIron;

  /// No description provided for @applOven.
  ///
  /// In en, this message translates to:
  /// **'Oven'**
  String get applOven;

  /// No description provided for @applToaster.
  ///
  /// In en, this message translates to:
  /// **'Toaster'**
  String get applToaster;

  /// No description provided for @applBlender.
  ///
  /// In en, this message translates to:
  /// **'Blender'**
  String get applBlender;

  /// No description provided for @applFan.
  ///
  /// In en, this message translates to:
  /// **'Fan'**
  String get applFan;

  /// No description provided for @applAc.
  ///
  /// In en, this message translates to:
  /// **'AC'**
  String get applAc;

  /// No description provided for @applDishwasher.
  ///
  /// In en, this message translates to:
  /// **'Dishwasher'**
  String get applDishwasher;

  /// No description provided for @applHairdryer.
  ///
  /// In en, this message translates to:
  /// **'Hairdryer'**
  String get applHairdryer;

  /// No description provided for @applKettle.
  ///
  /// In en, this message translates to:
  /// **'Kettle'**
  String get applKettle;

  /// No description provided for @applMixer.
  ///
  /// In en, this message translates to:
  /// **'Mixer'**
  String get applMixer;

  /// No description provided for @categoryGarden.
  ///
  /// In en, this message translates to:
  /// **'Garden'**
  String get categoryGarden;

  /// No description provided for @gardenPot.
  ///
  /// In en, this message translates to:
  /// **'Pot'**
  String get gardenPot;

  /// No description provided for @gardenCan.
  ///
  /// In en, this message translates to:
  /// **'Watering can'**
  String get gardenCan;

  /// No description provided for @gardenTree.
  ///
  /// In en, this message translates to:
  /// **'Tree'**
  String get gardenTree;

  /// No description provided for @gardenSwing.
  ///
  /// In en, this message translates to:
  /// **'Swing'**
  String get gardenSwing;

  /// No description provided for @gardenFence.
  ///
  /// In en, this message translates to:
  /// **'Fence'**
  String get gardenFence;

  /// No description provided for @gardenGrass.
  ///
  /// In en, this message translates to:
  /// **'Grass'**
  String get gardenGrass;

  /// No description provided for @gardenShovel.
  ///
  /// In en, this message translates to:
  /// **'Shovel'**
  String get gardenShovel;

  /// No description provided for @gardenRake.
  ///
  /// In en, this message translates to:
  /// **'Rake'**
  String get gardenRake;

  /// No description provided for @gardenHose.
  ///
  /// In en, this message translates to:
  /// **'Hose'**
  String get gardenHose;

  /// No description provided for @gardenWheelbarrow.
  ///
  /// In en, this message translates to:
  /// **'Wheelbarrow'**
  String get gardenWheelbarrow;

  /// No description provided for @gardenBench.
  ///
  /// In en, this message translates to:
  /// **'Bench'**
  String get gardenBench;

  /// No description provided for @gardenBirdhouse.
  ///
  /// In en, this message translates to:
  /// **'Birdhouse'**
  String get gardenBirdhouse;

  /// No description provided for @gardenPath.
  ///
  /// In en, this message translates to:
  /// **'Path'**
  String get gardenPath;

  /// No description provided for @gardenGreenhouse.
  ///
  /// In en, this message translates to:
  /// **'Greenhouse'**
  String get gardenGreenhouse;

  /// No description provided for @gardenFlowerbed.
  ///
  /// In en, this message translates to:
  /// **'Flowerbed'**
  String get gardenFlowerbed;

  /// No description provided for @categoryPets.
  ///
  /// In en, this message translates to:
  /// **'Pets'**
  String get categoryPets;

  /// No description provided for @petCat.
  ///
  /// In en, this message translates to:
  /// **'Pet cat'**
  String get petCat;

  /// No description provided for @petDog.
  ///
  /// In en, this message translates to:
  /// **'Pet dog'**
  String get petDog;

  /// No description provided for @petHamster.
  ///
  /// In en, this message translates to:
  /// **'Hamster'**
  String get petHamster;

  /// No description provided for @petParakeet.
  ///
  /// In en, this message translates to:
  /// **'Parakeet'**
  String get petParakeet;

  /// No description provided for @petGoldfish.
  ///
  /// In en, this message translates to:
  /// **'Goldfish'**
  String get petGoldfish;

  /// No description provided for @petRabbit.
  ///
  /// In en, this message translates to:
  /// **'Pet rabbit'**
  String get petRabbit;

  /// No description provided for @petTurtle.
  ///
  /// In en, this message translates to:
  /// **'Pet turtle'**
  String get petTurtle;

  /// No description provided for @petGuinea.
  ///
  /// In en, this message translates to:
  /// **'Guinea pig'**
  String get petGuinea;

  /// No description provided for @petKitten.
  ///
  /// In en, this message translates to:
  /// **'Kitten'**
  String get petKitten;

  /// No description provided for @petPuppy.
  ///
  /// In en, this message translates to:
  /// **'Puppy'**
  String get petPuppy;

  /// No description provided for @petMouse.
  ///
  /// In en, this message translates to:
  /// **'Pet mouse'**
  String get petMouse;

  /// No description provided for @petCanary.
  ///
  /// In en, this message translates to:
  /// **'Canary'**
  String get petCanary;

  /// No description provided for @petLizard.
  ///
  /// In en, this message translates to:
  /// **'Lizard'**
  String get petLizard;

  /// No description provided for @petBowl.
  ///
  /// In en, this message translates to:
  /// **'Pet bowl'**
  String get petBowl;

  /// No description provided for @petCage.
  ///
  /// In en, this message translates to:
  /// **'Cage'**
  String get petCage;

  /// No description provided for @categoryUtensils.
  ///
  /// In en, this message translates to:
  /// **'Tableware'**
  String get categoryUtensils;

  /// No description provided for @utensilSpoon.
  ///
  /// In en, this message translates to:
  /// **'Spoon'**
  String get utensilSpoon;

  /// No description provided for @utensilFork.
  ///
  /// In en, this message translates to:
  /// **'Fork'**
  String get utensilFork;

  /// No description provided for @utensilKnife.
  ///
  /// In en, this message translates to:
  /// **'Knife'**
  String get utensilKnife;

  /// No description provided for @utensilPlate.
  ///
  /// In en, this message translates to:
  /// **'Plate'**
  String get utensilPlate;

  /// No description provided for @utensilBowl.
  ///
  /// In en, this message translates to:
  /// **'Bowl'**
  String get utensilBowl;

  /// No description provided for @utensilCup.
  ///
  /// In en, this message translates to:
  /// **'Cup'**
  String get utensilCup;

  /// No description provided for @utensilGlass.
  ///
  /// In en, this message translates to:
  /// **'Glass'**
  String get utensilGlass;

  /// No description provided for @utensilMug.
  ///
  /// In en, this message translates to:
  /// **'Mug'**
  String get utensilMug;

  /// No description provided for @utensilPitcher.
  ///
  /// In en, this message translates to:
  /// **'Pitcher'**
  String get utensilPitcher;

  /// No description provided for @utensilTray.
  ///
  /// In en, this message translates to:
  /// **'Tray'**
  String get utensilTray;

  /// No description provided for @utensilNapkin.
  ///
  /// In en, this message translates to:
  /// **'Napkin'**
  String get utensilNapkin;

  /// No description provided for @utensilStraw.
  ///
  /// In en, this message translates to:
  /// **'Straw'**
  String get utensilStraw;

  /// No description provided for @utensilChopsticks.
  ///
  /// In en, this message translates to:
  /// **'Chopsticks'**
  String get utensilChopsticks;

  /// No description provided for @utensilTeaspoon.
  ///
  /// In en, this message translates to:
  /// **'Teaspoon'**
  String get utensilTeaspoon;

  /// No description provided for @utensilPlacemat.
  ///
  /// In en, this message translates to:
  /// **'Placemat'**
  String get utensilPlacemat;

  /// No description provided for @categoryRoutines.
  ///
  /// In en, this message translates to:
  /// **'Routines'**
  String get categoryRoutines;

  /// No description provided for @routineWake.
  ///
  /// In en, this message translates to:
  /// **'Wake up'**
  String get routineWake;

  /// No description provided for @routineBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get routineBreakfast;

  /// No description provided for @routineDress.
  ///
  /// In en, this message translates to:
  /// **'Get dressed'**
  String get routineDress;

  /// No description provided for @routineTeeth.
  ///
  /// In en, this message translates to:
  /// **'Brush teeth'**
  String get routineTeeth;

  /// No description provided for @routineBag.
  ///
  /// In en, this message translates to:
  /// **'Pack bag'**
  String get routineBag;

  /// No description provided for @routineSchool.
  ///
  /// In en, this message translates to:
  /// **'Go to school'**
  String get routineSchool;

  /// No description provided for @routinePlay.
  ///
  /// In en, this message translates to:
  /// **'Play time'**
  String get routinePlay;

  /// No description provided for @routineLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get routineLunch;

  /// No description provided for @routineHomework.
  ///
  /// In en, this message translates to:
  /// **'Homework'**
  String get routineHomework;

  /// No description provided for @routineSnack.
  ///
  /// In en, this message translates to:
  /// **'Snack'**
  String get routineSnack;

  /// No description provided for @routineDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get routineDinner;

  /// No description provided for @routineBath.
  ///
  /// In en, this message translates to:
  /// **'Bath'**
  String get routineBath;

  /// No description provided for @routinePajamas.
  ///
  /// In en, this message translates to:
  /// **'Pajamas'**
  String get routinePajamas;

  /// No description provided for @routineStory.
  ///
  /// In en, this message translates to:
  /// **'Story time'**
  String get routineStory;

  /// No description provided for @routineSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get routineSleep;

  /// No description provided for @categorySocial.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get categorySocial;

  /// No description provided for @socialHello.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get socialHello;

  /// No description provided for @socialBye.
  ///
  /// In en, this message translates to:
  /// **'Bye'**
  String get socialBye;

  /// No description provided for @socialPlease.
  ///
  /// In en, this message translates to:
  /// **'Please'**
  String get socialPlease;

  /// No description provided for @socialThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you'**
  String get socialThanks;

  /// No description provided for @socialSorry.
  ///
  /// In en, this message translates to:
  /// **'Sorry'**
  String get socialSorry;

  /// No description provided for @socialShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get socialShare;

  /// No description provided for @socialWait.
  ///
  /// In en, this message translates to:
  /// **'Wait turn'**
  String get socialWait;

  /// No description provided for @socialHelp.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get socialHelp;

  /// No description provided for @socialListen.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get socialListen;

  /// No description provided for @socialHighFive.
  ///
  /// In en, this message translates to:
  /// **'High five'**
  String get socialHighFive;

  /// No description provided for @socialKnock.
  ///
  /// In en, this message translates to:
  /// **'Knock'**
  String get socialKnock;

  /// No description provided for @socialTogether.
  ///
  /// In en, this message translates to:
  /// **'Play together'**
  String get socialTogether;

  /// No description provided for @socialInvite.
  ///
  /// In en, this message translates to:
  /// **'Come play'**
  String get socialInvite;

  /// No description provided for @socialQuiet.
  ///
  /// In en, this message translates to:
  /// **'Quiet'**
  String get socialQuiet;

  /// No description provided for @socialSit.
  ///
  /// In en, this message translates to:
  /// **'Sit together'**
  String get socialSit;

  /// No description provided for @categoryTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get categoryTime;

  /// No description provided for @timeMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get timeMorning;

  /// No description provided for @timeNoon.
  ///
  /// In en, this message translates to:
  /// **'Noon'**
  String get timeNoon;

  /// No description provided for @timeAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get timeAfternoon;

  /// No description provided for @timeEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get timeEvening;

  /// No description provided for @timeNight.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get timeNight;

  /// No description provided for @timeClock.
  ///
  /// In en, this message translates to:
  /// **'Clock'**
  String get timeClock;

  /// No description provided for @timeWatch.
  ///
  /// In en, this message translates to:
  /// **'Watch'**
  String get timeWatch;

  /// No description provided for @timeCalendar.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get timeCalendar;

  /// No description provided for @timeHourglass.
  ///
  /// In en, this message translates to:
  /// **'Hourglass'**
  String get timeHourglass;

  /// No description provided for @timeAlarm.
  ///
  /// In en, this message translates to:
  /// **'Alarm'**
  String get timeAlarm;

  /// No description provided for @timeTimer.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get timeTimer;

  /// No description provided for @timeToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get timeToday;

  /// No description provided for @timeTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get timeTomorrow;

  /// No description provided for @timeBedtime.
  ///
  /// In en, this message translates to:
  /// **'Bedtime'**
  String get timeBedtime;

  /// No description provided for @timeWait.
  ///
  /// In en, this message translates to:
  /// **'Wait'**
  String get timeWait;

  /// No description provided for @categoryTraffic.
  ///
  /// In en, this message translates to:
  /// **'Traffic'**
  String get categoryTraffic;

  /// No description provided for @trafficRedLight.
  ///
  /// In en, this message translates to:
  /// **'Red light'**
  String get trafficRedLight;

  /// No description provided for @trafficYellowLight.
  ///
  /// In en, this message translates to:
  /// **'Yellow light'**
  String get trafficYellowLight;

  /// No description provided for @trafficGreenLight.
  ///
  /// In en, this message translates to:
  /// **'Green light'**
  String get trafficGreenLight;

  /// No description provided for @trafficStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get trafficStop;

  /// No description provided for @trafficCrosswalk.
  ///
  /// In en, this message translates to:
  /// **'Crosswalk'**
  String get trafficCrosswalk;

  /// No description provided for @trafficWalk.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get trafficWalk;

  /// No description provided for @trafficDontWalk.
  ///
  /// In en, this message translates to:
  /// **'Don\'t walk'**
  String get trafficDontWalk;

  /// No description provided for @trafficSeatbelt.
  ///
  /// In en, this message translates to:
  /// **'Seatbelt'**
  String get trafficSeatbelt;

  /// No description provided for @trafficHelmet.
  ///
  /// In en, this message translates to:
  /// **'Helmet'**
  String get trafficHelmet;

  /// No description provided for @trafficCarSeat.
  ///
  /// In en, this message translates to:
  /// **'Car seat'**
  String get trafficCarSeat;

  /// No description provided for @trafficCone.
  ///
  /// In en, this message translates to:
  /// **'Cone'**
  String get trafficCone;

  /// No description provided for @trafficYield.
  ///
  /// In en, this message translates to:
  /// **'Yield'**
  String get trafficYield;

  /// No description provided for @trafficSidewalk.
  ///
  /// In en, this message translates to:
  /// **'Sidewalk'**
  String get trafficSidewalk;

  /// No description provided for @trafficSchoolSign.
  ///
  /// In en, this message translates to:
  /// **'School sign'**
  String get trafficSchoolSign;

  /// No description provided for @trafficZebra.
  ///
  /// In en, this message translates to:
  /// **'Zebra stripes'**
  String get trafficZebra;

  /// No description provided for @categoryCleaning.
  ///
  /// In en, this message translates to:
  /// **'Cleaning'**
  String get categoryCleaning;

  /// No description provided for @cleanBroom.
  ///
  /// In en, this message translates to:
  /// **'Broom'**
  String get cleanBroom;

  /// No description provided for @cleanMop.
  ///
  /// In en, this message translates to:
  /// **'Mop'**
  String get cleanMop;

  /// No description provided for @cleanDustpan.
  ///
  /// In en, this message translates to:
  /// **'Dustpan'**
  String get cleanDustpan;

  /// No description provided for @cleanCloth.
  ///
  /// In en, this message translates to:
  /// **'Cloth'**
  String get cleanCloth;

  /// No description provided for @cleanBucket.
  ///
  /// In en, this message translates to:
  /// **'Bucket'**
  String get cleanBucket;

  /// No description provided for @cleanTrash.
  ///
  /// In en, this message translates to:
  /// **'Trash can'**
  String get cleanTrash;

  /// No description provided for @cleanSpray.
  ///
  /// In en, this message translates to:
  /// **'Spray'**
  String get cleanSpray;

  /// No description provided for @cleanGloves.
  ///
  /// In en, this message translates to:
  /// **'Gloves'**
  String get cleanGloves;

  /// No description provided for @cleanDuster.
  ///
  /// In en, this message translates to:
  /// **'Duster'**
  String get cleanDuster;

  /// No description provided for @cleanRecycling.
  ///
  /// In en, this message translates to:
  /// **'Recycling'**
  String get cleanRecycling;

  /// No description provided for @cleanTrashBag.
  ///
  /// In en, this message translates to:
  /// **'Trash bag'**
  String get cleanTrashBag;

  /// No description provided for @cleanBrush.
  ///
  /// In en, this message translates to:
  /// **'Scrub brush'**
  String get cleanBrush;

  /// No description provided for @cleanSqueegee.
  ///
  /// In en, this message translates to:
  /// **'Squeegee'**
  String get cleanSqueegee;

  /// No description provided for @cleanSoapBottle.
  ///
  /// In en, this message translates to:
  /// **'Dish soap'**
  String get cleanSoapBottle;

  /// No description provided for @cleanToiletBrush.
  ///
  /// In en, this message translates to:
  /// **'Toilet brush'**
  String get cleanToiletBrush;

  /// No description provided for @categorySchoolDay.
  ///
  /// In en, this message translates to:
  /// **'School day'**
  String get categorySchoolDay;

  /// No description provided for @dayBell.
  ///
  /// In en, this message translates to:
  /// **'Bell'**
  String get dayBell;

  /// No description provided for @dayLineUp.
  ///
  /// In en, this message translates to:
  /// **'Line up'**
  String get dayLineUp;

  /// No description provided for @dayRecess.
  ///
  /// In en, this message translates to:
  /// **'Recess'**
  String get dayRecess;

  /// No description provided for @dayRaisingHand.
  ///
  /// In en, this message translates to:
  /// **'Raise hand'**
  String get dayRaisingHand;

  /// No description provided for @dayLunchbox.
  ///
  /// In en, this message translates to:
  /// **'Lunchbox'**
  String get dayLunchbox;

  /// No description provided for @dayHomework.
  ///
  /// In en, this message translates to:
  /// **'Homework'**
  String get dayHomework;

  /// No description provided for @dayWaterBottle.
  ///
  /// In en, this message translates to:
  /// **'Water bottle'**
  String get dayWaterBottle;

  /// No description provided for @dayCubbie.
  ///
  /// In en, this message translates to:
  /// **'Cubbie'**
  String get dayCubbie;

  /// No description provided for @dayCircleTime.
  ///
  /// In en, this message translates to:
  /// **'Circle time'**
  String get dayCircleTime;

  /// No description provided for @dayFlag.
  ///
  /// In en, this message translates to:
  /// **'Flag'**
  String get dayFlag;

  /// No description provided for @dayStar.
  ///
  /// In en, this message translates to:
  /// **'Star sticker'**
  String get dayStar;

  /// No description provided for @dayNameTag.
  ///
  /// In en, this message translates to:
  /// **'Name tag'**
  String get dayNameTag;

  /// No description provided for @dayBus.
  ///
  /// In en, this message translates to:
  /// **'School bus'**
  String get dayBus;

  /// No description provided for @dayHomeTime.
  ///
  /// In en, this message translates to:
  /// **'Home time'**
  String get dayHomeTime;

  /// No description provided for @dayShowTell.
  ///
  /// In en, this message translates to:
  /// **'Show and tell'**
  String get dayShowTell;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'en',
    'es',
    'fr',
    'hi',
    'pt',
    'ru',
    'tr',
    'ur',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
