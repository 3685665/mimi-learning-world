// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Mimi — мир обучения';

  @override
  String get chooseWorld => 'Выбери мир';

  @override
  String get mimiName => 'Mimi';

  @override
  String get categoryColors => 'Цвета';

  @override
  String get categoryShapes => 'Фигуры';

  @override
  String get categoryProfessions => 'Профессии';

  @override
  String get categoryFruits => 'Фрукты';

  @override
  String get categoryVegetables => 'Овощи';

  @override
  String get categoryAnimals => 'Животные';

  @override
  String get categoryToys => 'Игрушки';

  @override
  String get settings => 'Настройки';

  @override
  String get caregiver => 'Взрослый';

  @override
  String caregiverPrompt(int a, int b) {
    return 'Сколько будет $a + $b?';
  }

  @override
  String get caregiverHint => 'Это простая пауза, а не защита.';

  @override
  String get sound => 'Звук';

  @override
  String get music => 'Музыка';

  @override
  String get animation => 'Анимация';

  @override
  String get reducedMotion => 'Меньше движения';

  @override
  String get haptics => 'Вибрация';

  @override
  String get visualEffects => 'Эффекты';

  @override
  String get visualLow => 'Мало';

  @override
  String get visualMedium => 'Средне';

  @override
  String get visualHigh => 'Много';

  @override
  String get difficulty => 'Сложность';

  @override
  String get difficultyEasy => 'Легко';

  @override
  String get difficultyMedium => 'Средне';

  @override
  String get difficultyAdvanced => 'Сложнее';

  @override
  String get hints => 'Подсказки';

  @override
  String get textSize => 'Размер текста';

  @override
  String get textSmall => 'Маленький';

  @override
  String get textMedium => 'Средний';

  @override
  String get textLarge => 'Большой';

  @override
  String get language => 'Язык';

  @override
  String get resetSettings => 'Сбросить';

  @override
  String get resetDone => 'Настройки сброшены';

  @override
  String get about => 'О приложении';

  @override
  String get aboutBody =>
      'Mimi Learning World — спокойная игра для детей. Она не ставит диагноз, не лечит и не обещает улучшить аутизм. Подтверждение взрослого — простая пауза, а не защита. Личные данные не собираются. Приложение работает без интернета и без рекламы.';

  @override
  String get home => 'Домой';

  @override
  String get restart => 'Ещё раз';

  @override
  String get nextRound => 'Дальше';

  @override
  String get wellDone => 'Молодец';

  @override
  String get hintAction => 'Подсказка';

  @override
  String progressCount(int placed, int total) {
    return '$placed из $total';
  }

  @override
  String get close => 'Закрыть';

  @override
  String get onLabel => 'Да';

  @override
  String get offLabel => 'Нет';

  @override
  String get mimiIdleLabel => 'Mimi отдыхает';

  @override
  String get mimiHappyLabel => 'Mimi рада';

  @override
  String get mimiEncourageLabel => 'Mimi болеет за тебя';

  @override
  String get mimiCelebrateLabel => 'Mimi празднует';

  @override
  String get mimiSleepLabel => 'Mimi спит';

  @override
  String get colorRed => 'Красный';

  @override
  String get colorBlue => 'Синий';

  @override
  String get colorYellow => 'Жёлтый';

  @override
  String get colorGreen => 'Зелёный';

  @override
  String get colorOrange => 'Оранжевый';

  @override
  String get colorPurple => 'Фиолетовый';

  @override
  String get colorPink => 'Розовый';

  @override
  String get colorBrown => 'Коричневый';

  @override
  String get colorBlack => 'Чёрный';

  @override
  String get colorWhite => 'Белый';

  @override
  String get colorGray => 'Серый';

  @override
  String get colorTurquoise => 'Бирюзовый';

  @override
  String get colorPeach => 'Персиковый';

  @override
  String get colorGold => 'Золотой';

  @override
  String get colorNavy => 'Тёмно-синий';

  @override
  String get shapeCircle => 'Круг';

  @override
  String get shapeSquare => 'Квадрат';

  @override
  String get shapeTriangle => 'Треугольник';

  @override
  String get shapeStar => 'Звезда';

  @override
  String get shapeHeart => 'Сердце';

  @override
  String get shapeRectangle => 'Прямоугольник';

  @override
  String get shapeOval => 'Овал';

  @override
  String get shapeDiamond => 'Ромб';

  @override
  String get shapePentagon => 'Пятиугольник';

  @override
  String get shapeHexagon => 'Шестиугольник';

  @override
  String get shapeCrescent => 'Месяц';

  @override
  String get shapePlus => 'Плюс';

  @override
  String get shapeOctagon => 'Восьмиугольник';

  @override
  String get shapeArrow => 'Стрелка';

  @override
  String get shapeCloud => 'Облако';

  @override
  String get fruitApple => 'Яблоко';

  @override
  String get fruitBanana => 'Банан';

  @override
  String get fruitStrawberry => 'Клубника';

  @override
  String get fruitOrange => 'Апельсин';

  @override
  String get fruitGrapes => 'Виноград';

  @override
  String get fruitWatermelon => 'Арбуз';

  @override
  String get fruitPear => 'Груша';

  @override
  String get fruitCherry => 'Вишня';

  @override
  String get fruitPineapple => 'Ананас';

  @override
  String get fruitPeach => 'Персик';

  @override
  String get fruitLemon => 'Лимон';

  @override
  String get fruitKiwi => 'Киви';

  @override
  String get fruitMango => 'Манго';

  @override
  String get fruitBlueberry => 'Черника';

  @override
  String get fruitCoconut => 'Кокос';

  @override
  String get vegCarrot => 'Морковь';

  @override
  String get vegBroccoli => 'Брокколи';

  @override
  String get vegTomato => 'Помидор';

  @override
  String get vegCucumber => 'Огурец';

  @override
  String get vegCorn => 'Кукуруза';

  @override
  String get vegPotato => 'Картошка';

  @override
  String get vegBellPepper => 'Перец';

  @override
  String get vegOnion => 'Лук';

  @override
  String get vegLettuce => 'Салат';

  @override
  String get vegEggplant => 'Баклажан';

  @override
  String get vegPumpkin => 'Тыква';

  @override
  String get vegPeas => 'Горох';

  @override
  String get vegMushroom => 'Гриб';

  @override
  String get vegCabbage => 'Капуста';

  @override
  String get vegRadish => 'Редиска';

  @override
  String get animalBunny => 'Зайчик';

  @override
  String get animalCat => 'Кошка';

  @override
  String get animalDog => 'Собака';

  @override
  String get animalElephant => 'Слон';

  @override
  String get animalBird => 'Птица';

  @override
  String get animalFish => 'Рыба';

  @override
  String get animalLion => 'Лев';

  @override
  String get animalBear => 'Медведь';

  @override
  String get animalDuck => 'Утка';

  @override
  String get animalButterfly => 'Бабочка';

  @override
  String get animalTurtle => 'Черепаха';

  @override
  String get animalHorse => 'Лошадь';

  @override
  String get animalCow => 'Корова';

  @override
  String get animalMonkey => 'Обезьяна';

  @override
  String get animalOwl => 'Сова';

  @override
  String get jobDoctor => 'Врач';

  @override
  String get jobChef => 'Повар';

  @override
  String get jobFirefighter => 'Пожарный';

  @override
  String get jobTeacher => 'Учитель';

  @override
  String get jobPoliceOfficer => 'Полиция';

  @override
  String get jobFarmer => 'Фермер';

  @override
  String get jobPilot => 'Пилот';

  @override
  String get jobNurse => 'Медсестра';

  @override
  String get jobArtist => 'Художник';

  @override
  String get jobMusician => 'Музыкант';

  @override
  String get jobBuilder => 'Строитель';

  @override
  String get jobVeterinarian => 'Ветеринар';

  @override
  String get jobAstronaut => 'Космонавт';

  @override
  String get jobDentist => 'Стоматолог';

  @override
  String get jobBaker => 'Пекарь';

  @override
  String get toyBall => 'Мяч';

  @override
  String get toyTeddyBear => 'Мишка';

  @override
  String get toyBuildingBlock => 'Кубик';

  @override
  String get toyCar => 'Машинка';

  @override
  String get toyDoll => 'Кукла';

  @override
  String get toyPuzzle => 'Пазл';

  @override
  String get toyKite => 'Воздушный змей';

  @override
  String get toyDrum => 'Барабан';

  @override
  String get toyYoyo => 'Йо-йо';

  @override
  String get toyRobot => 'Робот';

  @override
  String get toyBalloon => 'Шарик';

  @override
  String get toySpinningTop => 'Юла';

  @override
  String get toyJumpRope => 'Скакалка';

  @override
  String get toyXylophone => 'Ксилофон';

  @override
  String get toyTrain => 'Паровозик';

  @override
  String get categoryEmotions => 'Эмоции';

  @override
  String get categoryBody => 'Тело';

  @override
  String get categoryClothes => 'Одежда';

  @override
  String get categoryCare => 'Уход';

  @override
  String get categoryHousehold => 'Дом';

  @override
  String get categoryMeals => 'Еда';

  @override
  String get categoryPeople => 'Люди';

  @override
  String get categoryPlaces => 'Места';

  @override
  String get categoryWeather => 'Погода';

  @override
  String get categoryActions => 'Действия';

  @override
  String get categoryNumbers => 'Цифры';

  @override
  String get categoryAlphabet => 'Алфавит';

  @override
  String get emotionHappy => 'Радость';

  @override
  String get emotionSad => 'Грусть';

  @override
  String get emotionAngry => 'Злость';

  @override
  String get emotionScared => 'Страх';

  @override
  String get emotionTired => 'Усталость';

  @override
  String get emotionSurprised => 'Удивление';

  @override
  String get emotionCalm => 'Спокойствие';

  @override
  String get emotionExcited => 'Восторг';

  @override
  String get emotionProud => 'Гордость';

  @override
  String get emotionShy => 'Стеснительность';

  @override
  String get emotionSick => 'Болезнь';

  @override
  String get emotionHungry => 'Голод';

  @override
  String get emotionLove => 'Любовь';

  @override
  String get emotionConfused => 'Путаница';

  @override
  String get emotionSleepy => 'Сонливость';

  @override
  String get bodyHead => 'Голова';

  @override
  String get bodyEye => 'Глаз';

  @override
  String get bodyEar => 'Ухо';

  @override
  String get bodyNose => 'Нос';

  @override
  String get bodyMouth => 'Рот';

  @override
  String get bodyHand => 'Рука';

  @override
  String get bodyFoot => 'Нога';

  @override
  String get bodyArm => 'Рука';

  @override
  String get bodyLeg => 'Нога';

  @override
  String get bodyHair => 'Волосы';

  @override
  String get bodyBelly => 'Живот';

  @override
  String get bodyTooth => 'Зуб';

  @override
  String get bodyFinger => 'Палец';

  @override
  String get bodyNeck => 'Шея';

  @override
  String get bodyBack => 'Спина';

  @override
  String get clothTshirt => 'Футболка';

  @override
  String get clothPants => 'Брюки';

  @override
  String get clothDress => 'Платье';

  @override
  String get clothSocks => 'Носки';

  @override
  String get clothShoes => 'Обувь';

  @override
  String get clothHat => 'Шляпа';

  @override
  String get clothCoat => 'Пальто';

  @override
  String get clothPajamas => 'Пижама';

  @override
  String get clothSkirt => 'Юбка';

  @override
  String get clothGloves => 'Перчатки';

  @override
  String get clothScarf => 'Шарф';

  @override
  String get clothUndershirt => 'Майка';

  @override
  String get clothBoots => 'Сапоги';

  @override
  String get clothSweater => 'Свитер';

  @override
  String get clothRaincoat => 'Дождевик';

  @override
  String get careToothbrush => 'Щётка';

  @override
  String get careToothpaste => 'Паста';

  @override
  String get careSoap => 'Мыло';

  @override
  String get careTowel => 'Полотенце';

  @override
  String get careComb => 'Расчёска';

  @override
  String get careShampoo => 'Шампунь';

  @override
  String get careToilet => 'Туалет';

  @override
  String get careBath => 'Ванна';

  @override
  String get careTissue => 'Платок';

  @override
  String get careSponge => 'Губка';

  @override
  String get careHairbrush => 'Щётка';

  @override
  String get careSink => 'Раковина';

  @override
  String get careLotion => 'Крем';

  @override
  String get careBandage => 'Пластырь';

  @override
  String get careWipes => 'Салфетки';

  @override
  String get houseTable => 'Стол';

  @override
  String get houseChair => 'Стул';

  @override
  String get houseBed => 'Кровать';

  @override
  String get houseLamp => 'Лампа';

  @override
  String get houseDoor => 'Дверь';

  @override
  String get houseWindow => 'Окно';

  @override
  String get houseCup => 'Кружка';

  @override
  String get housePlate => 'Тарелка';

  @override
  String get houseSpoon => 'Ложка';

  @override
  String get houseFork => 'Вилка';

  @override
  String get housePillow => 'Подушка';

  @override
  String get houseClock => 'Часы';

  @override
  String get houseSofa => 'Диван';

  @override
  String get houseKey => 'Ключ';

  @override
  String get housePhone => 'Телефон';

  @override
  String get mealBread => 'Хлеб';

  @override
  String get mealMilk => 'Молоко';

  @override
  String get mealEgg => 'Яйцо';

  @override
  String get mealSoup => 'Суп';

  @override
  String get mealPasta => 'Паста';

  @override
  String get mealRice => 'Рис';

  @override
  String get mealCheese => 'Сыр';

  @override
  String get mealChicken => 'Курица';

  @override
  String get mealWater => 'Вода';

  @override
  String get mealJuice => 'Сок';

  @override
  String get mealYogurt => 'Йогурт';

  @override
  String get mealSandwich => 'Сэндвич';

  @override
  String get mealCookie => 'Печенье';

  @override
  String get mealCereal => 'Хлопья';

  @override
  String get mealPizza => 'Пицца';

  @override
  String get personMom => 'Мама';

  @override
  String get personDad => 'Папа';

  @override
  String get personSister => 'Сестра';

  @override
  String get personBrother => 'Брат';

  @override
  String get personBaby => 'Малыш';

  @override
  String get personGrandma => 'Бабушка';

  @override
  String get personGrandpa => 'Дедушка';

  @override
  String get personFriend => 'Друг';

  @override
  String get personBoy => 'Мальчик';

  @override
  String get personGirl => 'Девочка';

  @override
  String get personFamily => 'Семья';

  @override
  String get personMe => 'Я';

  @override
  String get personTeacher => 'Учитель';

  @override
  String get personNeighbor => 'Сосед';

  @override
  String get personChild => 'Ребёнок';

  @override
  String get placeHome => 'Дом';

  @override
  String get placeSchool => 'Школа';

  @override
  String get placePark => 'Парк';

  @override
  String get placeStore => 'Магазин';

  @override
  String get placeHospital => 'Больница';

  @override
  String get placeToilet => 'Туалет';

  @override
  String get placePlayground => 'Площадка';

  @override
  String get placeLibrary => 'Библиотека';

  @override
  String get placeRestaurant => 'Ресторан';

  @override
  String get placeBeach => 'Пляж';

  @override
  String get placeZoo => 'Зоопарк';

  @override
  String get placeFarm => 'Ферма';

  @override
  String get placeBusStop => 'Остановка';

  @override
  String get placePool => 'Бассейн';

  @override
  String get placePharmacy => 'Аптека';

  @override
  String get weatherSunny => 'Солнечно';

  @override
  String get weatherRainy => 'Дождь';

  @override
  String get weatherCloudy => 'Облачно';

  @override
  String get weatherSnowy => 'Снег';

  @override
  String get weatherWindy => 'Ветер';

  @override
  String get weatherStormy => 'Гроза';

  @override
  String get weatherRainbow => 'Радуга';

  @override
  String get weatherHot => 'Жара';

  @override
  String get weatherCold => 'Холод';

  @override
  String get weatherFoggy => 'Туман';

  @override
  String get weatherMoon => 'Луна';

  @override
  String get weatherStars => 'Звёзды';

  @override
  String get weatherSunrise => 'Рассвет';

  @override
  String get weatherLightning => 'Молния';

  @override
  String get weatherUmbrella => 'Зонт';

  @override
  String get actionEat => 'Есть';

  @override
  String get actionDrink => 'Пить';

  @override
  String get actionSleep => 'Спать';

  @override
  String get actionWashHands => 'Мыть';

  @override
  String get actionBrushTeeth => 'Чистить';

  @override
  String get actionDress => 'Одеться';

  @override
  String get actionPlay => 'Играть';

  @override
  String get actionWalk => 'Идти';

  @override
  String get actionSit => 'Сидеть';

  @override
  String get actionRead => 'Читать';

  @override
  String get actionWrite => 'Писать';

  @override
  String get actionHug => 'Обнять';

  @override
  String get actionWave => 'Махать';

  @override
  String get actionListen => 'Слушать';

  @override
  String get actionHelp => 'Помощь';

  @override
  String get number1 => '1';

  @override
  String get number2 => '2';

  @override
  String get number3 => '3';

  @override
  String get number4 => '4';

  @override
  String get number5 => '5';

  @override
  String get number6 => '6';

  @override
  String get number7 => '7';

  @override
  String get number8 => '8';

  @override
  String get number9 => '9';

  @override
  String get number10 => '10';

  @override
  String get number11 => '11';

  @override
  String get number12 => '12';

  @override
  String get number13 => '13';

  @override
  String get number14 => '14';

  @override
  String get number15 => '15';

  @override
  String get letterA => 'A';

  @override
  String get letterB => 'B';

  @override
  String get letterC => 'C';

  @override
  String get letterD => 'D';

  @override
  String get letterE => 'E';

  @override
  String get letterF => 'F';

  @override
  String get letterG => 'G';

  @override
  String get letterH => 'H';

  @override
  String get letterI => 'I';

  @override
  String get letterJ => 'J';

  @override
  String get letterK => 'K';

  @override
  String get letterL => 'L';

  @override
  String get letterM => 'M';

  @override
  String get letterN => 'N';

  @override
  String get letterO => 'O';

  @override
  String get letterP => 'P';

  @override
  String get letterQ => 'Q';

  @override
  String get letterR => 'R';

  @override
  String get letterS => 'S';

  @override
  String get letterT => 'T';

  @override
  String get letterU => 'U';

  @override
  String get letterV => 'V';

  @override
  String get letterW => 'W';

  @override
  String get letterX => 'X';

  @override
  String get letterY => 'Y';

  @override
  String get letterZ => 'Z';

  @override
  String get categoryInsects => 'Жуки';

  @override
  String get bugLadybug => 'Божья коровка';

  @override
  String get bugBee => 'Пчела';

  @override
  String get bugAnt => 'Муравей';

  @override
  String get bugSnail => 'Улитка';

  @override
  String get bugGrasshopper => 'Кузнечик';

  @override
  String get bugFirefly => 'Светлячок';

  @override
  String get bugDragonfly => 'Стрекоза';

  @override
  String get bugCaterpillar => 'Гусеница';

  @override
  String get bugBeetle => 'Жук';

  @override
  String get bugSpider => 'Паук';

  @override
  String get bugWorm => 'Червяк';

  @override
  String get bugMosquito => 'Комар';

  @override
  String get bugCricket => 'Сверчок';

  @override
  String get bugMoth => 'Моль';

  @override
  String get bugLadyfly => 'Муха';

  @override
  String get categorySea => 'Море';

  @override
  String get seaWhale => 'Кит';

  @override
  String get seaDolphin => 'Дельфин';

  @override
  String get seaShark => 'Акула';

  @override
  String get seaOctopus => 'Осьминог';

  @override
  String get seaStarfish => 'Морская звезда';

  @override
  String get seaCrab => 'Краб';

  @override
  String get seaSeahorse => 'Морской конёк';

  @override
  String get seaJellyfish => 'Медуза';

  @override
  String get seaClownfish => 'Рыба-клоун';

  @override
  String get seaSeal => 'Тюлень';

  @override
  String get seaRay => 'Скат';

  @override
  String get seaLobster => 'Лобстер';

  @override
  String get seaCoral => 'Коралл';

  @override
  String get seaShell => 'Ракушка';

  @override
  String get seaPenguin => 'Пингвин';

  @override
  String get categoryFlowers => 'Цветы';

  @override
  String get flowerRose => 'Роза';

  @override
  String get flowerDaisy => 'Ромашка';

  @override
  String get flowerTulip => 'Тюльпан';

  @override
  String get flowerSunflower => 'Подсолнух';

  @override
  String get flowerLily => 'Лилия';

  @override
  String get flowerLavender => 'Лаванда';

  @override
  String get flowerOrchid => 'Орхидея';

  @override
  String get flowerDandelion => 'Одуванчик';

  @override
  String get flowerPoppy => 'Мак';

  @override
  String get flowerCarnation => 'Гвоздика';

  @override
  String get flowerLotus => 'Лотос';

  @override
  String get flowerBlossom => 'Цветок';

  @override
  String get flowerHibiscus => 'Гибискус';

  @override
  String get flowerViolet => 'Фиалка';

  @override
  String get flowerBluebell => 'Колокольчик';

  @override
  String get categoryInstruments => 'Музыка';

  @override
  String get musicPiano => 'Пианино';

  @override
  String get musicGuitar => 'Гитара';

  @override
  String get musicViolin => 'Скрипка';

  @override
  String get musicFlute => 'Флейта';

  @override
  String get musicDrum => 'Барабан';

  @override
  String get musicTrumpet => 'Труба';

  @override
  String get musicHarp => 'Арфа';

  @override
  String get musicSaxophone => 'Саксофон';

  @override
  String get musicTriangle => 'Треугольник';

  @override
  String get musicTambourine => 'Бубен';

  @override
  String get musicAccordion => 'Гармонь';

  @override
  String get musicUkulele => 'Укулеле';

  @override
  String get musicBell => 'Колокол';

  @override
  String get musicRecorder => 'Блокфлейта';

  @override
  String get musicMaracas => 'Маракасы';

  @override
  String get categorySpace => 'Космос';

  @override
  String get spaceSun => 'Солнце';

  @override
  String get spaceMoon => 'Луна';

  @override
  String get spaceStar => 'Звезда';

  @override
  String get spaceEarth => 'Земля';

  @override
  String get spaceMars => 'Марс';

  @override
  String get spaceSaturn => 'Сатурн';

  @override
  String get spaceRocket => 'Ракета';

  @override
  String get spaceComet => 'Комета';

  @override
  String get spaceAlien => 'Пришелец';

  @override
  String get spaceSatellite => 'Спутник';

  @override
  String get spaceTelescope => 'Телескоп';

  @override
  String get spaceGalaxy => 'Галактика';

  @override
  String get spaceUfo => 'НЛО';

  @override
  String get spaceMeteor => 'Метеор';

  @override
  String get spacePlanet => 'Планета';

  @override
  String get categoryDinosaurs => 'Дино';

  @override
  String get dinoTrex => 'Тираннозавр';

  @override
  String get dinoTriceratops => 'Трицератопс';

  @override
  String get dinoStegosaurus => 'Стегозавр';

  @override
  String get dinoBrachiosaurus => 'Длинношеий';

  @override
  String get dinoPterodactyl => 'Птерозавр';

  @override
  String get dinoVelociraptor => 'Раптор';

  @override
  String get dinoSpinosaurus => 'Спинозавр';

  @override
  String get dinoAnkylosaurus => 'Анкилозавр';

  @override
  String get dinoParasaurolophus => 'Гребень';

  @override
  String get dinoEgg => 'Яйцо';

  @override
  String get dinoFossil => 'Ископаемое';

  @override
  String get dinoVolcano => 'Вулкан';

  @override
  String get dinoPalm => 'Пальма';

  @override
  String get dinoNest => 'Гнездо';

  @override
  String get dinoFootprint => 'След';

  @override
  String get categorySports => 'Спорт';

  @override
  String get sportSoccer => 'Футбол';

  @override
  String get sportBasketball => 'Баскетбол';

  @override
  String get sportTennis => 'Теннис';

  @override
  String get sportSwimming => 'Плавание';

  @override
  String get sportRunning => 'Бег';

  @override
  String get sportCycling => 'Велоспорт';

  @override
  String get sportBaseball => 'Бейсбол';

  @override
  String get sportVolleyball => 'Волейбол';

  @override
  String get sportSkating => 'Коньки';

  @override
  String get sportSkiing => 'Лыжи';

  @override
  String get sportYoga => 'Йога';

  @override
  String get sportPingPong => 'Пинг-понг';

  @override
  String get sportGolf => 'Гольф';

  @override
  String get sportHockey => 'Хоккей';

  @override
  String get sportJumping => 'Прыжки';

  @override
  String get categorySchoolItems => 'Школа';

  @override
  String get schoolBag => 'Рюкзак';

  @override
  String get schoolPencil => 'Карандаш';

  @override
  String get schoolNotebook => 'Тетрадь';

  @override
  String get schoolEraser => 'Ластик';

  @override
  String get schoolScissors => 'Ножницы';

  @override
  String get schoolRuler => 'Линейка';

  @override
  String get schoolCrayon => 'Мелок';

  @override
  String get schoolGlue => 'Клей';

  @override
  String get schoolSharpener => 'Точилка';

  @override
  String get schoolDesk => 'Парта';

  @override
  String get schoolBoard => 'Доска';

  @override
  String get schoolBook => 'Книга';

  @override
  String get schoolPaint => 'Краска';

  @override
  String get schoolCalculator => 'Калькулятор';

  @override
  String get schoolGlobe => 'Глобус';

  @override
  String get categorySeasons => 'Сезоны';

  @override
  String get seasonSpring => 'Весна';

  @override
  String get seasonSummer => 'Лето';

  @override
  String get seasonAutumn => 'Осень';

  @override
  String get seasonWinter => 'Зима';

  @override
  String get seasonLeaf => 'Лист';

  @override
  String get seasonSnowflake => 'Снежинка';

  @override
  String get seasonPicnic => 'Пикник';

  @override
  String get seasonBoot => 'Сапог';

  @override
  String get seasonMittem => 'Варежка';

  @override
  String get seasonKite => 'Воздушный змей';

  @override
  String get seasonIcicle => 'Сосулька';

  @override
  String get seasonBlossomTree => 'Цветение';

  @override
  String get seasonHarvest => 'Урожай';

  @override
  String get seasonPuddle => 'Лужа';

  @override
  String get seasonSunhat => 'Шляпа';

  @override
  String get categoryDesserts => 'Сладости';

  @override
  String get sweetCake => 'Торт';

  @override
  String get sweetIceCream => 'Мороженое';

  @override
  String get sweetChocolate => 'Шоколад';

  @override
  String get sweetCookie => 'Печенье';

  @override
  String get sweetWaffle => 'Вафля';

  @override
  String get sweetDonut => 'Пончик';

  @override
  String get sweetCupcake => 'Капкейк';

  @override
  String get sweetPudding => 'Пудинг';

  @override
  String get sweetMacaron => 'Макарон';

  @override
  String get sweetCandy => 'Конфета';

  @override
  String get sweetPie => 'Пирог';

  @override
  String get sweetBrownie => 'Брауни';

  @override
  String get sweetLollipop => 'Леденец';

  @override
  String get sweetPancake => 'Блин';

  @override
  String get sweetGelato => 'Джелато';

  @override
  String get categoryRooms => 'Комнаты';

  @override
  String get roomBedroom => 'Спальня';

  @override
  String get roomKitchen => 'Кухня';

  @override
  String get roomBathroom => 'Ванная';

  @override
  String get roomLiving => 'Гостиная';

  @override
  String get roomHall => 'Коридор';

  @override
  String get roomBalcony => 'Балкон';

  @override
  String get roomDining => 'Столовая';

  @override
  String get roomKids => 'Игровая';

  @override
  String get roomStudy => 'Кабинет';

  @override
  String get roomGarage => 'Гараж';

  @override
  String get roomLaundry => 'Прачечная';

  @override
  String get roomAttic => 'Чердак';

  @override
  String get roomBasement => 'Подвал';

  @override
  String get roomPorch => 'Крыльцо';

  @override
  String get roomCloset => 'Кладовка';

  @override
  String get categoryAppliances => 'Техника';

  @override
  String get applFridge => 'Холодильник';

  @override
  String get applWasher => 'Стиралка';

  @override
  String get applTv => 'Телевизор';

  @override
  String get applVacuum => 'Пылесос';

  @override
  String get applMicrowave => 'Микроволновка';

  @override
  String get applIron => 'Утюг';

  @override
  String get applOven => 'Духовка';

  @override
  String get applToaster => 'Тостер';

  @override
  String get applBlender => 'Блендер';

  @override
  String get applFan => 'Вентилятор';

  @override
  String get applAc => 'Кондиционер';

  @override
  String get applDishwasher => 'Посудомойка';

  @override
  String get applHairdryer => 'Фен';

  @override
  String get applKettle => 'Чайник';

  @override
  String get applMixer => 'Миксер';

  @override
  String get categoryGarden => 'Сад';

  @override
  String get gardenPot => 'Горшок';

  @override
  String get gardenCan => 'Лейка';

  @override
  String get gardenTree => 'Дерево';

  @override
  String get gardenSwing => 'Качели';

  @override
  String get gardenFence => 'Забор';

  @override
  String get gardenGrass => 'Трава';

  @override
  String get gardenShovel => 'Лопата';

  @override
  String get gardenRake => 'Грабли';

  @override
  String get gardenHose => 'Шланг';

  @override
  String get gardenWheelbarrow => 'Тачка';

  @override
  String get gardenBench => 'Скамейка';

  @override
  String get gardenBirdhouse => 'Скворечник';

  @override
  String get gardenPath => 'Тропинка';

  @override
  String get gardenGreenhouse => 'Теплица';

  @override
  String get gardenFlowerbed => 'Клумба';

  @override
  String get categoryPets => 'Питомцы';

  @override
  String get petCat => 'Кошка';

  @override
  String get petDog => 'Собака';

  @override
  String get petHamster => 'Хомяк';

  @override
  String get petParakeet => 'Попугай';

  @override
  String get petGoldfish => 'Золотая рыбка';

  @override
  String get petRabbit => 'Кролик';

  @override
  String get petTurtle => 'Черепаха';

  @override
  String get petGuinea => 'Морская свинка';

  @override
  String get petKitten => 'Котёнок';

  @override
  String get petPuppy => 'Щенок';

  @override
  String get petMouse => 'Мышка';

  @override
  String get petCanary => 'Канарейка';

  @override
  String get petLizard => 'Ящерица';

  @override
  String get petBowl => 'Миска';

  @override
  String get petCage => 'Клетка';

  @override
  String get categoryUtensils => 'Посуда';

  @override
  String get utensilSpoon => 'Ложка';

  @override
  String get utensilFork => 'Вилка';

  @override
  String get utensilKnife => 'Нож';

  @override
  String get utensilPlate => 'Тарелка';

  @override
  String get utensilBowl => 'Миска';

  @override
  String get utensilCup => 'Чашка';

  @override
  String get utensilGlass => 'Стакан';

  @override
  String get utensilMug => 'Кружка';

  @override
  String get utensilPitcher => 'Кувшин';

  @override
  String get utensilTray => 'Поднос';

  @override
  String get utensilNapkin => 'Салфетка';

  @override
  String get utensilStraw => 'Трубочка';

  @override
  String get utensilChopsticks => 'Палочки';

  @override
  String get utensilTeaspoon => 'Чайная ложка';

  @override
  String get utensilPlacemat => 'Салфетка под тарелку';

  @override
  String get categoryRoutines => 'Распорядок';

  @override
  String get routineWake => 'Подъём';

  @override
  String get routineBreakfast => 'Завтрак';

  @override
  String get routineDress => 'Одевание';

  @override
  String get routineTeeth => 'Чистка зубов';

  @override
  String get routineBag => 'Сбор сумки';

  @override
  String get routineSchool => 'В школу';

  @override
  String get routinePlay => 'Игра';

  @override
  String get routineLunch => 'Обед';

  @override
  String get routineHomework => 'Уроки';

  @override
  String get routineSnack => 'Перекус';

  @override
  String get routineDinner => 'Ужин';

  @override
  String get routineBath => 'Ванна';

  @override
  String get routinePajamas => 'Пижама';

  @override
  String get routineStory => 'Сказка';

  @override
  String get routineSleep => 'Сон';

  @override
  String get categorySocial => 'Общение';

  @override
  String get socialHello => 'Привет';

  @override
  String get socialBye => 'Пока';

  @override
  String get socialPlease => 'Пожалуйста';

  @override
  String get socialThanks => 'Спасибо';

  @override
  String get socialSorry => 'Извини';

  @override
  String get socialShare => 'Делиться';

  @override
  String get socialWait => 'Ждать очередь';

  @override
  String get socialHelp => 'Помощь';

  @override
  String get socialListen => 'Слушать';

  @override
  String get socialHighFive => 'Дай пять';

  @override
  String get socialKnock => 'Стук';

  @override
  String get socialTogether => 'Играть вместе';

  @override
  String get socialInvite => 'Иди играть';

  @override
  String get socialQuiet => 'Тихо';

  @override
  String get socialSit => 'Сесть рядом';

  @override
  String get categoryTime => 'Время';

  @override
  String get timeMorning => 'Утро';

  @override
  String get timeNoon => 'Полдень';

  @override
  String get timeAfternoon => 'День';

  @override
  String get timeEvening => 'Вечер';

  @override
  String get timeNight => 'Ночь';

  @override
  String get timeClock => 'Часы';

  @override
  String get timeWatch => 'Наручные часы';

  @override
  String get timeCalendar => 'Календарь';

  @override
  String get timeHourglass => 'Песочные часы';

  @override
  String get timeAlarm => 'Будильник';

  @override
  String get timeTimer => 'Таймер';

  @override
  String get timeToday => 'Сегодня';

  @override
  String get timeTomorrow => 'Завтра';

  @override
  String get timeBedtime => 'Спать';

  @override
  String get timeWait => 'Подожди';

  @override
  String get categoryTraffic => 'Дорога';

  @override
  String get trafficRedLight => 'Красный свет';

  @override
  String get trafficYellowLight => 'Жёлтый свет';

  @override
  String get trafficGreenLight => 'Зелёный свет';

  @override
  String get trafficStop => 'Стоп';

  @override
  String get trafficCrosswalk => 'Пешеходный переход';

  @override
  String get trafficWalk => 'Идти';

  @override
  String get trafficDontWalk => 'Не ходи';

  @override
  String get trafficSeatbelt => 'Ремень';

  @override
  String get trafficHelmet => 'Шлем';

  @override
  String get trafficCarSeat => 'Автокресло';

  @override
  String get trafficCone => 'Конус';

  @override
  String get trafficYield => 'Уступи';

  @override
  String get trafficSidewalk => 'Тротуар';

  @override
  String get trafficSchoolSign => 'Знак школы';

  @override
  String get trafficZebra => 'Зебра';

  @override
  String get categoryCleaning => 'Уборка';

  @override
  String get cleanBroom => 'Метла';

  @override
  String get cleanMop => 'Швабра';

  @override
  String get cleanDustpan => 'Совок';

  @override
  String get cleanCloth => 'Тряпка';

  @override
  String get cleanBucket => 'Ведро';

  @override
  String get cleanTrash => 'Мусор';

  @override
  String get cleanSpray => 'Спрей';

  @override
  String get cleanGloves => 'Перчатки';

  @override
  String get cleanDuster => 'Сметка';

  @override
  String get cleanRecycling => 'Переработка';

  @override
  String get cleanTrashBag => 'Пакет';

  @override
  String get cleanBrush => 'Щётка';

  @override
  String get cleanSqueegee => 'Сгон';

  @override
  String get cleanSoapBottle => 'Средство';

  @override
  String get cleanToiletBrush => 'Ёршик';

  @override
  String get categorySchoolDay => 'Школьный день';

  @override
  String get dayBell => 'Звонок';

  @override
  String get dayLineUp => 'В ряд';

  @override
  String get dayRecess => 'Перемена';

  @override
  String get dayRaisingHand => 'Рука';

  @override
  String get dayLunchbox => 'Ланчбокс';

  @override
  String get dayHomework => 'Задание';

  @override
  String get dayWaterBottle => 'Бутылка';

  @override
  String get dayCubbie => 'Шкафчик';

  @override
  String get dayCircleTime => 'Круг';

  @override
  String get dayFlag => 'Флаг';

  @override
  String get dayStar => 'Звезда';

  @override
  String get dayNameTag => 'Бейдж';

  @override
  String get dayBus => 'Школьный автобус';

  @override
  String get dayHomeTime => 'Домой';

  @override
  String get dayShowTell => 'Показ';
}
