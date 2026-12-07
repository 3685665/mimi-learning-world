import 'dart:math' as math;

import 'package:flutter/material.dart';

part 'pictogram_daily.dart';
part 'pictogram_worlds.dart';
part 'pictogram_life.dart';

void paintPictogram(
  Canvas canvas,
  Size size, {
  required String itemId,
  required bool outlined,
  bool linesOnly = false,
}) {
  PictogramPen(canvas, size, outlined, linesOnly: linesOnly).paint(itemId);
}

class PictogramPen {
  PictogramPen(this.canvas, this.size, this.outlined, {this.linesOnly = false});

  final Canvas canvas;
  final Size size;
  final bool outlined;
  final bool linesOnly;

  double get w => size.width;
  double get h => size.height;
  Offset get c => Offset(w * 0.5, h * 0.5);

  Paint fill(Color color) {
    return Paint()
      ..color = outlined ? color.withValues(alpha: 0.72) : color
      ..style = PaintingStyle.fill;
  }

  Paint line(Color color) {
    return Paint()
      ..color = linesOnly ? const Color(0xFF5A4A52) : color
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * (outlined || linesOnly ? 0.07 : 0.05)
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
  }

  void blob(Path path, Color color) {
    if (!linesOnly) {
      canvas.drawPath(path, fill(color));
    }
    if (outlined || linesOnly) {
      canvas.drawPath(path, line(color));
    }
  }

  void circle(Offset center, double radius, Color color) {
    blob(
      Path()..addOval(Rect.fromCircle(center: center, radius: radius)),
      color,
    );
  }

  void roundRect(Rect rect, double radius, Color color) {
    blob(
      Path()..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius))),
      color,
    );
  }

  void oval(Rect rect, Color color) {
    blob(Path()..addOval(rect), color);
  }

  void plus(Offset center, double length, double arm, Color color) {
    roundRect(
      Rect.fromCenter(center: center, width: length, height: arm),
      arm * 0.4,
      color,
    );
    roundRect(
      Rect.fromCenter(center: center, width: arm, height: length),
      arm * 0.4,
      color,
    );
  }

  void face(Offset center, double radius) {
    circle(center, radius, const Color(0xFFF7D2B8));
    final eye = Paint()..color = const Color(0xFF5A4A52);
    if (!outlined && !linesOnly) {
      canvas.drawCircle(
        center.translate(-radius * 0.32, -radius * 0.08),
        radius * 0.1,
        eye,
      );
      canvas.drawCircle(
        center.translate(radius * 0.32, -radius * 0.08),
        radius * 0.1,
        eye,
      );
    }
  }

  /// Nested catalog art (same blobs / items as in-game pictures).
  void paintCatalog(String id, {double cx = 0.5, double cy = 0.5, double scale = 1}) {
    canvas.save();
    canvas.translate(cx * w - w * 0.5 * scale, cy * h - h * 0.5 * scale);
    canvas.scale(scale);
    paint(id);
    canvas.restore();
  }

  void paint(String id) {
    switch (id) {
      case 'jobDoctor':
        _doctor();
      case 'jobChef':
        _chef();
      case 'jobFirefighter':
        _firefighter();
      case 'jobTeacher':
        _teacher();
      case 'jobPoliceOfficer':
        _police();
      case 'jobFarmer':
        _farmer();
      case 'jobPilot':
        _pilot();
      case 'jobNurse':
        _nurse();
      case 'jobArtist':
        _artist();
      case 'jobMusician':
        _musician();
      case 'jobBuilder':
        _builder();
      case 'jobVeterinarian':
        _vet();
      case 'jobAstronaut':
        _astronaut();
      case 'jobDentist':
        _dentist();
      case 'jobBaker':
        _baker();
      case 'vehicleCar':
        _car(const Color(0xFF89B8E0));
      case 'vehicleBus':
        _bus();
      case 'vehicleTrain':
        _train();
      case 'vehicleAirplane':
        _plane();
      case 'vehicleBicycle':
        _bike();
      case 'vehicleBoat':
        _boat();
      case 'vehicleMotorcycle':
        _moto();
      case 'vehicleTruck':
        _truck();
      case 'vehicleHelicopter':
        _heli();
      case 'vehicleTractor':
        _tractor();
      case 'vehicleAmbulance':
        _car(const Color(0xFFF2F2F2), badge: const Color(0xFFE58B8B));
      case 'vehicleFireTruck':
        _truck(color: const Color(0xFFE07A7A));
      case 'vehiclePoliceCar':
        _car(const Color(0xFF6D8CB8), badge: const Color(0xFFF0D56A));
      case 'vehicleShip':
        _ship();
      case 'vehicleScooter':
        _scooter();
      case 'fruitApple':
        _apple();
      case 'fruitBanana':
        _banana();
      case 'fruitStrawberry':
        _strawberry();
      case 'fruitOrange':
        _citrus(const Color(0xFFF0A56B));
      case 'fruitGrapes':
        _grapes();
      case 'fruitWatermelon':
        _watermelon();
      case 'fruitPear':
        _pear();
      case 'fruitCherry':
        _cherry();
      case 'fruitPineapple':
        _pineapple();
      case 'fruitPeach':
        _citrus(const Color(0xFFF3B89A));
      case 'fruitLemon':
        _citrus(const Color(0xFFF0D56A));
      case 'fruitKiwi':
        _kiwi();
      case 'fruitMango':
        _mango();
      case 'fruitBlueberry':
        _blueberry();
      case 'fruitCoconut':
        _coconut();
      case 'vegCarrot':
        _carrot();
      case 'vegBroccoli':
        _broccoli();
      case 'vegTomato':
        _tomato();
      case 'vegCucumber':
        _cucumber();
      case 'vegCorn':
        _corn();
      case 'vegPotato':
        oval(
          Rect.fromCenter(center: c, width: w * 0.42, height: h * 0.52),
          const Color(0xFFC4A484),
        );
      case 'vegBellPepper':
        _pepper();
      case 'vegOnion':
        _onion();
      case 'vegLettuce':
        _lettuce();
      case 'vegEggplant':
        _eggplant();
      case 'vegPumpkin':
        _pumpkin();
      case 'vegPeas':
        _peas();
      case 'vegMushroom':
        _mushroom();
      case 'vegCabbage':
        circle(c, w * 0.3, const Color(0xFFB7D9B0));
      case 'vegRadish':
        _radish();
      case 'animalBunny':
        _bunny();
      case 'animalCat':
        _cat();
      case 'animalDog':
        _dog();
      case 'animalElephant':
        _elephant();
      case 'animalBird':
        _bird();
      case 'animalFish':
        _fish();
      case 'animalLion':
        _lion();
      case 'animalBear':
        _bear();
      case 'animalDuck':
        _duck();
      case 'animalButterfly':
        _butterfly();
      case 'animalTurtle':
        _turtle();
      case 'animalHorse':
        _horse();
      case 'animalCow':
        _cow();
      case 'animalMonkey':
        _monkey();
      case 'animalOwl':
        _owl();
      case 'toyBall':
        circle(c, w * 0.3, const Color(0xFFE58B8B));
      case 'toyTeddyBear':
        _teddy();
      case 'toyBuildingBlock':
        _block();
      case 'toyCar':
        _car(const Color(0xFFF0A56B));
      case 'toyDoll':
        _doll();
      case 'toyPuzzle':
        _puzzle();
      case 'toyKite':
        _kite();
      case 'toyDrum':
        _drum();
      case 'toyYoyo':
        _yoyo();
      case 'toyRobot':
        _robot();
      case 'toyBalloon':
        _balloon();
      case 'toySpinningTop':
        _top();
      case 'toyJumpRope':
        _rope();
      case 'toyXylophone':
        _xylophone();
      case 'toyTrain':
        _train();
      case 'modeExplore':
        _modeExplore();
      case 'modeMatch':
        _modeMatch();
      case 'modeListen':
        _modeListen();
      case 'modeColor':
        _modeColor();
      case 'modePuzzle':
        _modePuzzle();
      case 'modeShoppingList':
        _modeShoppingList();
      case 'modeFindProduct':
        _modeFindProduct();
      case 'modePutInCart':
        _modePutInCart();
      case 'modeSortProducts':
        _modeSortProducts();
      case 'modeMemory':
        _modeMemory();
      case 'modeColorMatch':
        _modeColorMatch();
      case 'modeCountProducts':
        _modeCountProducts();
      case 'modeCheckout':
        _modeCheckout();
      default:
        if (paintDailyPictogram(this, id)) {
          return;
        }
        if (paintWorldPictogram(this, id)) {
          return;
        }
        if (paintLifePictogram(this, id)) {
          return;
        }
        circle(c, w * 0.28, const Color(0xFFD9C7F0));
    }
  }

  void _doctor() {
    face(Offset(w * 0.5, h * 0.26), w * 0.14);
    roundRect(
      Rect.fromLTWH(w * 0.24, h * 0.4, w * 0.52, h * 0.44),
      w * 0.08,
      const Color(0xFF9FD0E6),
    );
    plus(Offset(w * 0.5, h * 0.62), w * 0.28, w * 0.1, const Color(0xFFE45B6A));
  }

  void _chef() {
    roundRect(
      Rect.fromLTWH(w * 0.3, h * 0.08, w * 0.4, h * 0.18),
      w * 0.12,
      const Color(0xFFE8EEF4),
    );
    roundRect(
      Rect.fromLTWH(w * 0.42, h * 0.22, w * 0.16, h * 0.1),
      w * 0.04,
      const Color(0xFFE8EEF4),
    );
    face(Offset(w * 0.5, h * 0.42), w * 0.14);
    roundRect(
      Rect.fromLTWH(w * 0.28, h * 0.56, w * 0.44, h * 0.28),
      w * 0.08,
      const Color(0xFFE8A07A),
    );
  }

  void _firefighter() {
    roundRect(
      Rect.fromLTWH(w * 0.26, h * 0.12, w * 0.48, h * 0.16),
      w * 0.06,
      const Color(0xFFE07A7A),
    );
    face(Offset(w * 0.5, h * 0.38), w * 0.14);
    roundRect(
      Rect.fromLTWH(w * 0.28, h * 0.52, w * 0.44, h * 0.3),
      w * 0.08,
      const Color(0xFFE07A7A),
    );
    plus(
      Offset(w * 0.5, h * 0.66),
      w * 0.16,
      w * 0.055,
      const Color(0xFFF0D56A),
    );
  }

  void _teacher() {
    face(Offset(w * 0.5, h * 0.28), w * 0.14);
    roundRect(
      Rect.fromLTWH(w * 0.18, h * 0.48, w * 0.64, h * 0.36),
      w * 0.06,
      const Color(0xFF8FCB9B),
    );
    roundRect(
      Rect.fromLTWH(w * 0.26, h * 0.56, w * 0.2, h * 0.2),
      w * 0.04,
      const Color(0xFFE58B8B),
    );
    roundRect(
      Rect.fromLTWH(w * 0.52, h * 0.58, w * 0.22, h * 0.16),
      w * 0.03,
      const Color(0xFFF7F3EE),
    );
  }

  void _police() {
    roundRect(
      Rect.fromLTWH(w * 0.3, h * 0.1, w * 0.4, h * 0.14),
      w * 0.05,
      const Color(0xFF5D7AA3),
    );
    circle(Offset(w * 0.5, h * 0.16), w * 0.045, const Color(0xFFF0D56A));
    face(Offset(w * 0.5, h * 0.36), w * 0.14);
    roundRect(
      Rect.fromLTWH(w * 0.28, h * 0.5, w * 0.44, h * 0.32),
      w * 0.08,
      const Color(0xFF5D7AA3),
    );
  }

  void _farmer() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.2),
        width: w * 0.62,
        height: h * 0.12,
      ),
      const Color(0xFFE6C25A),
    );
    circle(Offset(w * 0.5, h * 0.22), w * 0.14, const Color(0xFFE6C25A));
    face(Offset(w * 0.5, h * 0.4), w * 0.13);
    roundRect(
      Rect.fromLTWH(w * 0.3, h * 0.54, w * 0.4, h * 0.3),
      w * 0.08,
      const Color(0xFF8FCB9B),
    );
  }

  void _pilot() {
    roundRect(
      Rect.fromLTWH(w * 0.28, h * 0.12, w * 0.44, h * 0.12),
      w * 0.04,
      const Color(0xFF5D7AA3),
    );
    face(Offset(w * 0.5, h * 0.36), w * 0.14);
    roundRect(
      Rect.fromLTWH(w * 0.28, h * 0.5, w * 0.44, h * 0.32),
      w * 0.08,
      const Color(0xFF5D7AA3),
    );
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.64),
        width: w * 0.24,
        height: h * 0.08,
      ),
      const Color(0xFFF0D56A),
    );
  }

  void _nurse() {
    face(Offset(w * 0.5, h * 0.3), w * 0.14);
    roundRect(
      Rect.fromLTWH(w * 0.26, h * 0.44, w * 0.48, h * 0.4),
      w * 0.08,
      const Color(0xFFB7E3D0),
    );
    plus(Offset(w * 0.5, h * 0.64), w * 0.22, w * 0.08, const Color(0xFFE45B6A));
  }

  void _artist() {
    face(Offset(w * 0.5, h * 0.3), w * 0.14);
    circle(Offset(w * 0.5, h * 0.16), w * 0.1, const Color(0xFF5C5560));
    circle(Offset(w * 0.32, h * 0.68), w * 0.08, const Color(0xFFE58B8B));
    circle(Offset(w * 0.48, h * 0.7), w * 0.08, const Color(0xFFF0D56A));
    circle(Offset(w * 0.64, h * 0.66), w * 0.08, const Color(0xFF89B8E0));
    roundRect(
      Rect.fromLTWH(w * 0.7, h * 0.5, w * 0.08, h * 0.28),
      w * 0.03,
      const Color(0xFFC4A484),
    );
  }

  void _musician() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.46, h * 0.58),
        width: w * 0.36,
        height: h * 0.4,
      ),
      const Color(0xFFC4A484),
    );
    circle(Offset(w * 0.46, h * 0.58), w * 0.1, const Color(0xFFF7F3EE));
    roundRect(
      Rect.fromLTWH(w * 0.58, h * 0.18, w * 0.08, h * 0.36),
      w * 0.03,
      const Color(0xFFC4A484),
    );
    circle(Offset(w * 0.72, h * 0.26), w * 0.05, const Color(0xFF4A3F4A));
    circle(Offset(w * 0.8, h * 0.36), w * 0.05, const Color(0xFF4A3F4A));
  }

  void _builder() {
    roundRect(
      Rect.fromLTWH(w * 0.26, h * 0.12, w * 0.48, h * 0.14),
      w * 0.04,
      const Color(0xFFF0D56A),
    );
    face(Offset(w * 0.5, h * 0.38), w * 0.14);
    roundRect(
      Rect.fromLTWH(w * 0.28, h * 0.52, w * 0.44, h * 0.3),
      w * 0.08,
      const Color(0xFFF0A56B),
    );
  }

  void _vet() {
    face(Offset(w * 0.5, h * 0.28), w * 0.13);
    roundRect(
      Rect.fromLTWH(w * 0.28, h * 0.44, w * 0.44, h * 0.22),
      w * 0.08,
      const Color(0xFF8FCB9B),
    );
    circle(Offset(w * 0.38, h * 0.76), w * 0.08, const Color(0xFFF0C48A));
    circle(Offset(w * 0.56, h * 0.76), w * 0.1, const Color(0xFFF0C48A));
    plus(
      Offset(w * 0.72, h * 0.7),
      w * 0.14,
      w * 0.045,
      const Color(0xFFE58B8B),
    );
  }

  void _astronaut() {
    circle(Offset(w * 0.5, h * 0.38), w * 0.24, const Color(0xFFE8EEF4));
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.38),
        width: w * 0.32,
        height: h * 0.22,
      ),
      const Color(0xFF89B8E0),
    );
    face(Offset(w * 0.5, h * 0.38), w * 0.1);
    roundRect(
      Rect.fromLTWH(w * 0.3, h * 0.6, w * 0.4, h * 0.24),
      w * 0.08,
      const Color(0xFFE8EEF4),
    );
  }

  void _dentist() {
    final tooth = Path()
      ..moveTo(w * 0.32, h * 0.28)
      ..lineTo(w * 0.68, h * 0.28)
      ..quadraticBezierTo(w * 0.74, h * 0.5, w * 0.62, h * 0.78)
      ..quadraticBezierTo(w * 0.5, h * 0.62, w * 0.38, h * 0.78)
      ..quadraticBezierTo(w * 0.26, h * 0.5, w * 0.32, h * 0.28)
      ..close();
    blob(tooth, const Color(0xFFE8F4FA));
    plus(
      Offset(w * 0.5, h * 0.46),
      w * 0.2,
      w * 0.07,
      const Color(0xFF5DA9D0),
    );
  }

  void _baker() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.42),
        width: w * 0.56,
        height: h * 0.28,
      ),
      const Color(0xFFE6C25A),
    );
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.58),
        width: w * 0.62,
        height: h * 0.22,
      ),
      const Color(0xFFC4A484),
    );
    circle(Offset(w * 0.38, h * 0.4), w * 0.035, const Color(0xFFF7F3EE));
    circle(Offset(w * 0.5, h * 0.36), w * 0.03, const Color(0xFFF7F3EE));
    circle(Offset(w * 0.62, h * 0.4), w * 0.035, const Color(0xFFF7F3EE));
  }

  void _car(Color color, {Color? badge}) {
    roundRect(
      Rect.fromLTWH(w * 0.14, h * 0.42, w * 0.72, h * 0.24),
      w * 0.08,
      color,
    );
    roundRect(
      Rect.fromLTWH(w * 0.28, h * 0.28, w * 0.4, h * 0.18),
      w * 0.06,
      color,
    );
    circle(Offset(w * 0.3, h * 0.7), w * 0.08, const Color(0xFF5C5560));
    circle(Offset(w * 0.7, h * 0.7), w * 0.08, const Color(0xFF5C5560));
    if (badge != null) {
      plus(Offset(w * 0.5, h * 0.52), w * 0.16, w * 0.05, badge);
    }
  }

  void _bus() {
    roundRect(
      Rect.fromLTWH(w * 0.12, h * 0.28, w * 0.76, h * 0.4),
      w * 0.08,
      const Color(0xFFF0D56A),
    );
    for (final x in [0.24, 0.42, 0.6]) {
      roundRect(
        Rect.fromLTWH(w * x, h * 0.34, w * 0.12, h * 0.12),
        w * 0.03,
        const Color(0xFFBFDFF0),
      );
    }
    circle(Offset(w * 0.3, h * 0.72), w * 0.08, const Color(0xFF5C5560));
    circle(Offset(w * 0.7, h * 0.72), w * 0.08, const Color(0xFF5C5560));
  }

  void _train() {
    roundRect(
      Rect.fromLTWH(w * 0.12, h * 0.34, w * 0.34, h * 0.3),
      w * 0.06,
      const Color(0xFFE58B8B),
    );
    roundRect(
      Rect.fromLTWH(w * 0.5, h * 0.38, w * 0.36, h * 0.26),
      w * 0.06,
      const Color(0xFF89B8E0),
    );
    circle(Offset(w * 0.26, h * 0.72), w * 0.07, const Color(0xFF5C5560));
    circle(Offset(w * 0.66, h * 0.72), w * 0.07, const Color(0xFF5C5560));
    circle(Offset(w * 0.28, h * 0.22), w * 0.05, const Color(0xFF5C5560));
  }

  void _plane() {
    oval(
      Rect.fromCenter(center: c, width: w * 0.72, height: h * 0.16),
      const Color(0xFFB7B2B8),
    );
    oval(
      Rect.fromCenter(center: c, width: w * 0.16, height: h * 0.62),
      const Color(0xFFB7B2B8),
    );
    circle(Offset(w * 0.78, h * 0.5), w * 0.06, const Color(0xFF89B8E0));
  }

  void _bike() {
    circle(Offset(w * 0.28, h * 0.64), w * 0.14, const Color(0xFF5C5560));
    circle(Offset(w * 0.72, h * 0.64), w * 0.14, const Color(0xFF5C5560));
    canvas.drawLine(
      Offset(w * 0.28, h * 0.64),
      Offset(w * 0.5, h * 0.36),
      line(const Color(0xFF89B8E0)),
    );
    canvas.drawLine(
      Offset(w * 0.5, h * 0.36),
      Offset(w * 0.72, h * 0.64),
      line(const Color(0xFF89B8E0)),
    );
    canvas.drawLine(
      Offset(w * 0.5, h * 0.36),
      Offset(w * 0.42, h * 0.28),
      line(const Color(0xFF89B8E0)),
    );
  }

  void _boat() {
    final hull = Path()
      ..moveTo(w * 0.16, h * 0.52)
      ..lineTo(w * 0.84, h * 0.52)
      ..lineTo(w * 0.72, h * 0.74)
      ..lineTo(w * 0.28, h * 0.74)
      ..close();
    blob(hull, const Color(0xFF89B8E0));
    final sail = Path()
      ..moveTo(w * 0.5, h * 0.18)
      ..lineTo(w * 0.72, h * 0.5)
      ..lineTo(w * 0.5, h * 0.5)
      ..close();
    blob(sail, const Color(0xFFF7F3EE));
  }

  void _moto() {
    circle(Offset(w * 0.28, h * 0.68), w * 0.1, const Color(0xFF5C5560));
    circle(Offset(w * 0.72, h * 0.68), w * 0.1, const Color(0xFF5C5560));
    roundRect(
      Rect.fromLTWH(w * 0.3, h * 0.44, w * 0.4, h * 0.14),
      w * 0.06,
      const Color(0xFFE58B8B),
    );
    canvas.drawLine(
      Offset(w * 0.62, h * 0.44),
      Offset(w * 0.74, h * 0.3),
      line(const Color(0xFF5C5560)),
    );
  }

  void _truck({Color color = const Color(0xFFF0A56B)}) {
    roundRect(
      Rect.fromLTWH(w * 0.12, h * 0.4, w * 0.46, h * 0.26),
      w * 0.05,
      color,
    );
    roundRect(
      Rect.fromLTWH(w * 0.58, h * 0.3, w * 0.26, h * 0.36),
      w * 0.05,
      color,
    );
    circle(Offset(w * 0.28, h * 0.72), w * 0.08, const Color(0xFF5C5560));
    circle(Offset(w * 0.7, h * 0.72), w * 0.08, const Color(0xFF5C5560));
  }

  void _heli() {
    canvas.drawLine(
      Offset(w * 0.16, h * 0.22),
      Offset(w * 0.84, h * 0.22),
      line(const Color(0xFF5C5560)),
    );
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.5),
        width: w * 0.5,
        height: h * 0.28,
      ),
      const Color(0xFF89B8E0),
    );
    roundRect(
      Rect.fromLTWH(w * 0.7, h * 0.46, w * 0.18, h * 0.08),
      w * 0.03,
      const Color(0xFF89B8E0),
    );
  }

  void _tractor() {
    circle(Offset(w * 0.3, h * 0.68), w * 0.16, const Color(0xFF5C5560));
    circle(Offset(w * 0.7, h * 0.7), w * 0.1, const Color(0xFF5C5560));
    roundRect(
      Rect.fromLTWH(w * 0.28, h * 0.32, w * 0.42, h * 0.26),
      w * 0.06,
      const Color(0xFF8FCB9B),
    );
  }

  void _ship() {
    final hull = Path()
      ..moveTo(w * 0.1, h * 0.5)
      ..lineTo(w * 0.9, h * 0.5)
      ..lineTo(w * 0.78, h * 0.76)
      ..lineTo(w * 0.22, h * 0.76)
      ..close();
    blob(hull, const Color(0xFF5D7AA3));
    roundRect(
      Rect.fromLTWH(w * 0.36, h * 0.28, w * 0.28, h * 0.22),
      w * 0.04,
      const Color(0xFFF7F3EE),
    );
  }

  void _scooter() {
    circle(Offset(w * 0.28, h * 0.7), w * 0.09, const Color(0xFF5C5560));
    circle(Offset(w * 0.72, h * 0.7), w * 0.09, const Color(0xFF5C5560));
    canvas.drawLine(
      Offset(w * 0.28, h * 0.7),
      Offset(w * 0.72, h * 0.7),
      line(const Color(0xFFE58B8B)),
    );
    canvas.drawLine(
      Offset(w * 0.66, h * 0.7),
      Offset(w * 0.66, h * 0.36),
      line(const Color(0xFFE58B8B)),
    );
  }

  void _apple() {
    circle(Offset(w * 0.5, h * 0.54), w * 0.24, const Color(0xFFE58B8B));
    canvas.drawLine(
      Offset(w * 0.5, h * 0.32),
      Offset(w * 0.5, h * 0.2),
      line(const Color(0xFF8FCB9B)),
    );
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.6, h * 0.24),
        width: w * 0.16,
        height: h * 0.1,
      ),
      const Color(0xFF8FCB9B),
    );
  }

  void _banana() {
    final path = Path()
      ..moveTo(w * 0.18, h * 0.38)
      ..quadraticBezierTo(w * 0.5, h * 0.18, w * 0.84, h * 0.46)
      ..quadraticBezierTo(w * 0.52, h * 0.42, w * 0.22, h * 0.58)
      ..close();
    blob(path, const Color(0xFFF0D56A));
  }

  void _strawberry() {
    final path = Path()
      ..moveTo(w * 0.5, h * 0.8)
      ..quadraticBezierTo(w * 0.16, h * 0.5, w * 0.28, h * 0.32)
      ..lineTo(w * 0.72, h * 0.32)
      ..quadraticBezierTo(w * 0.84, h * 0.5, w * 0.5, h * 0.8)
      ..close();
    blob(path, const Color(0xFFE07A86));
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.26),
        width: w * 0.28,
        height: h * 0.12,
      ),
      const Color(0xFF8FCB9B),
    );
  }

  void _citrus(Color color) {
    circle(c, w * 0.28, color);
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.58, h * 0.26),
        width: w * 0.16,
        height: h * 0.1,
      ),
      const Color(0xFF8FCB9B),
    );
  }

  void _grapes() {
    const color = Color(0xFFB79AD4);
    circle(Offset(w * 0.4, h * 0.42), w * 0.1, color);
    circle(Offset(w * 0.56, h * 0.4), w * 0.1, color);
    circle(Offset(w * 0.38, h * 0.58), w * 0.1, color);
    circle(Offset(w * 0.54, h * 0.58), w * 0.1, color);
    circle(Offset(w * 0.46, h * 0.72), w * 0.1, color);
    canvas.drawLine(
      Offset(w * 0.5, h * 0.22),
      Offset(w * 0.5, h * 0.36),
      line(const Color(0xFF8FCB9B)),
    );
  }

  void _watermelon() {
    final slice = Path()
      ..moveTo(w * 0.18, h * 0.7)
      ..quadraticBezierTo(w * 0.5, h * 0.16, w * 0.82, h * 0.7)
      ..close();
    blob(slice, const Color(0xFFE58B8B));
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.7),
        width: w * 0.64,
        height: h * 0.2,
      ),
      math.pi,
      math.pi,
      false,
      line(const Color(0xFF8FCB9B)),
    );
  }

  void _pear() {
    circle(Offset(w * 0.5, h * 0.6), w * 0.2, const Color(0xFFC5D67A));
    circle(Offset(w * 0.5, h * 0.4), w * 0.14, const Color(0xFFC5D67A));
    canvas.drawLine(
      Offset(w * 0.5, h * 0.26),
      Offset(w * 0.5, h * 0.16),
      line(const Color(0xFF8FCB9B)),
    );
  }

  void _cherry() {
    circle(Offset(w * 0.38, h * 0.62), w * 0.12, const Color(0xFFE07A7A));
    circle(Offset(w * 0.62, h * 0.58), w * 0.12, const Color(0xFFE07A7A));
    canvas.drawLine(
      Offset(w * 0.38, h * 0.5),
      Offset(w * 0.5, h * 0.22),
      line(const Color(0xFF8FCB9B)),
    );
    canvas.drawLine(
      Offset(w * 0.62, h * 0.46),
      Offset(w * 0.5, h * 0.22),
      line(const Color(0xFF8FCB9B)),
    );
  }

  void _pineapple() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.58),
        width: w * 0.36,
        height: h * 0.44,
      ),
      const Color(0xFFE6C25A),
    );
    final leaf = Path()
      ..moveTo(w * 0.5, h * 0.16)
      ..lineTo(w * 0.62, h * 0.4)
      ..lineTo(w * 0.38, h * 0.4)
      ..close();
    blob(leaf, const Color(0xFF8FCB9B));
  }

  void _kiwi() {
    circle(c, w * 0.28, const Color(0xFF8FCB9B));
    circle(c, w * 0.16, const Color(0xFFF0D56A));
    circle(c, w * 0.05, const Color(0xFF5C5560));
  }

  void _mango() {
    oval(
      Rect.fromCenter(center: c, width: w * 0.42, height: h * 0.56),
      const Color(0xFFF0A56B),
    );
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.6, h * 0.26),
        width: w * 0.16,
        height: h * 0.1,
      ),
      const Color(0xFF8FCB9B),
    );
  }

  void _blueberry() {
    circle(Offset(w * 0.38, h * 0.5), w * 0.14, const Color(0xFF7A8ED0));
    circle(Offset(w * 0.58, h * 0.46), w * 0.14, const Color(0xFF7A8ED0));
    circle(Offset(w * 0.5, h * 0.64), w * 0.13, const Color(0xFF7A8ED0));
  }

  void _coconut() {
    circle(c, w * 0.28, const Color(0xFFC4A484));
    circle(Offset(w * 0.42, h * 0.42), w * 0.03, const Color(0xFF5C5560));
    circle(Offset(w * 0.52, h * 0.4), w * 0.03, const Color(0xFF5C5560));
    circle(Offset(w * 0.48, h * 0.5), w * 0.03, const Color(0xFF5C5560));
  }

  void _carrot() {
    final body = Path()
      ..moveTo(w * 0.5, h * 0.84)
      ..lineTo(w * 0.68, h * 0.3)
      ..lineTo(w * 0.32, h * 0.3)
      ..close();
    blob(body, const Color(0xFFF0A56B));
    canvas.drawLine(
      Offset(w * 0.5, h * 0.3),
      Offset(w * 0.5, h * 0.14),
      line(const Color(0xFF8FCB9B)),
    );
    canvas.drawLine(
      Offset(w * 0.5, h * 0.3),
      Offset(w * 0.38, h * 0.16),
      line(const Color(0xFF8FCB9B)),
    );
    canvas.drawLine(
      Offset(w * 0.5, h * 0.3),
      Offset(w * 0.62, h * 0.16),
      line(const Color(0xFF8FCB9B)),
    );
  }

  void _broccoli() {
    circle(Offset(w * 0.4, h * 0.38), w * 0.14, const Color(0xFF6FAF7A));
    circle(Offset(w * 0.58, h * 0.34), w * 0.15, const Color(0xFF6FAF7A));
    circle(Offset(w * 0.5, h * 0.48), w * 0.13, const Color(0xFF6FAF7A));
    roundRect(
      Rect.fromLTWH(w * 0.44, h * 0.56, w * 0.12, h * 0.26),
      w * 0.04,
      const Color(0xFFC5D67A),
    );
  }

  void _tomato() {
    circle(Offset(w * 0.5, h * 0.54), w * 0.24, const Color(0xFFE07A7A));
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.3),
        width: w * 0.22,
        height: h * 0.1,
      ),
      const Color(0xFF8FCB9B),
    );
  }

  void _cucumber() {
    oval(
      Rect.fromCenter(center: c, width: w * 0.24, height: h * 0.7),
      const Color(0xFF8FCB9B),
    );
  }

  void _corn() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.52),
        width: w * 0.28,
        height: h * 0.5,
      ),
      const Color(0xFFF0D56A),
    );
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.36, h * 0.28),
        width: w * 0.14,
        height: h * 0.22,
      ),
      const Color(0xFF8FCB9B),
    );
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.64, h * 0.28),
        width: w * 0.14,
        height: h * 0.22,
      ),
      const Color(0xFF8FCB9B),
    );
  }

  void _pepper() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.54),
        width: w * 0.4,
        height: h * 0.42,
      ),
      const Color(0xFFE07A7A),
    );
    canvas.drawLine(
      Offset(w * 0.5, h * 0.32),
      Offset(w * 0.5, h * 0.18),
      line(const Color(0xFF8FCB9B)),
    );
  }

  void _onion() {
    circle(Offset(w * 0.5, h * 0.54), w * 0.24, const Color(0xFFE8C6F0));
    canvas.drawLine(
      Offset(w * 0.5, h * 0.3),
      Offset(w * 0.5, h * 0.16),
      line(const Color(0xFF8FCB9B)),
    );
  }

  void _lettuce() {
    circle(Offset(w * 0.4, h * 0.5), w * 0.18, const Color(0xFF8FCB9B));
    circle(Offset(w * 0.58, h * 0.48), w * 0.18, const Color(0xFFB7D9B0));
    circle(Offset(w * 0.5, h * 0.6), w * 0.16, const Color(0xFF8FCB9B));
  }

  void _eggplant() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.56),
        width: w * 0.34,
        height: h * 0.48,
      ),
      const Color(0xFFB79AD4),
    );
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.28),
        width: w * 0.2,
        height: h * 0.1,
      ),
      const Color(0xFF8FCB9B),
    );
  }

  void _pumpkin() {
    oval(
      Rect.fromCenter(center: c, width: w * 0.56, height: h * 0.42),
      const Color(0xFFF0A56B),
    );
    canvas.drawLine(
      Offset(w * 0.5, h * 0.3),
      Offset(w * 0.5, h * 0.18),
      line(const Color(0xFF8FCB9B)),
    );
  }

  void _peas() {
    oval(
      Rect.fromCenter(center: c, width: w * 0.22, height: h * 0.64),
      const Color(0xFF8FCB9B),
    );
    circle(Offset(w * 0.5, h * 0.36), w * 0.06, const Color(0xFF6FAF7A));
    circle(Offset(w * 0.5, h * 0.5), w * 0.06, const Color(0xFF6FAF7A));
    circle(Offset(w * 0.5, h * 0.64), w * 0.06, const Color(0xFF6FAF7A));
  }

  void _mushroom() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.4),
        width: w * 0.56,
        height: h * 0.28,
      ),
      const Color(0xFFE58B8B),
    );
    roundRect(
      Rect.fromLTWH(w * 0.42, h * 0.48, w * 0.16, h * 0.28),
      w * 0.05,
      const Color(0xFFF7F3EE),
    );
  }

  void _radish() {
    circle(Offset(w * 0.5, h * 0.56), w * 0.2, const Color(0xFFF0A8C4));
    canvas.drawLine(
      Offset(w * 0.5, h * 0.36),
      Offset(w * 0.5, h * 0.18),
      line(const Color(0xFF8FCB9B)),
    );
  }

  void _bunny() {
    circle(Offset(w * 0.5, h * 0.54), w * 0.2, const Color(0xFFFFF1E8));
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.38, h * 0.28),
        width: w * 0.1,
        height: h * 0.28,
      ),
      const Color(0xFFFFF1E8),
    );
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.62, h * 0.28),
        width: w * 0.1,
        height: h * 0.28,
      ),
      const Color(0xFFFFF1E8),
    );
    if (!outlined) {
      circle(Offset(w * 0.42, h * 0.52), w * 0.025, const Color(0xFF5A4A52));
      circle(Offset(w * 0.58, h * 0.52), w * 0.025, const Color(0xFF5A4A52));
    }
  }

  void _cat() {
    circle(Offset(w * 0.5, h * 0.54), w * 0.22, const Color(0xFFF0C48A));
    final left = Path()
      ..addPolygon([
        Offset(w * 0.32, h * 0.42),
        Offset(w * 0.24, h * 0.2),
        Offset(w * 0.44, h * 0.38),
      ], true);
    final right = Path()
      ..addPolygon([
        Offset(w * 0.68, h * 0.42),
        Offset(w * 0.76, h * 0.2),
        Offset(w * 0.56, h * 0.38),
      ], true);
    blob(left, const Color(0xFFF0C48A));
    blob(right, const Color(0xFFF0C48A));
  }

  void _dog() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.54, h * 0.5),
        width: w * 0.46,
        height: h * 0.4,
      ),
      const Color(0xFFD2B48C),
    );
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.26, h * 0.5),
        width: w * 0.16,
        height: h * 0.22,
      ),
      const Color(0xFFD2B48C),
    );
    circle(Offset(w * 0.62, h * 0.58), w * 0.04, const Color(0xFF5C5560));
  }

  void _elephant() {
    circle(Offset(w * 0.46, h * 0.5), w * 0.22, const Color(0xFFB7B2B8));
    roundRect(
      Rect.fromLTWH(w * 0.54, h * 0.5, w * 0.12, h * 0.3),
      w * 0.06,
      const Color(0xFFB7B2B8),
    );
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.28, h * 0.52),
        width: w * 0.14,
        height: h * 0.2,
      ),
      const Color(0xFFB7B2B8),
    );
  }

  void _bird() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.48, h * 0.52),
        width: w * 0.42,
        height: h * 0.28,
      ),
      const Color(0xFF89B8E0),
    );
    circle(Offset(w * 0.7, h * 0.44), w * 0.1, const Color(0xFF89B8E0));
    final beak = Path()
      ..addPolygon([
        Offset(w * 0.8, h * 0.44),
        Offset(w * 0.92, h * 0.48),
        Offset(w * 0.8, h * 0.52),
      ], true);
    blob(beak, const Color(0xFFF0A56B));
  }

  void _fish() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.46, h * 0.5),
        width: w * 0.46,
        height: h * 0.28,
      ),
      const Color(0xFF89B8E0),
    );
    final tail = Path()
      ..addPolygon([
        Offset(w * 0.22, h * 0.5),
        Offset(w * 0.08, h * 0.34),
        Offset(w * 0.08, h * 0.66),
      ], true);
    blob(tail, const Color(0xFF89B8E0));
    circle(Offset(w * 0.6, h * 0.46), w * 0.03, const Color(0xFF5C5560));
  }

  void _lion() {
    circle(Offset(w * 0.5, h * 0.5), w * 0.26, const Color(0xFFE6C25A));
    circle(Offset(w * 0.5, h * 0.5), w * 0.16, const Color(0xFFF0C48A));
  }

  void _bear() {
    circle(Offset(w * 0.5, h * 0.54), w * 0.22, const Color(0xFFC4A484));
    circle(Offset(w * 0.34, h * 0.34), w * 0.08, const Color(0xFFC4A484));
    circle(Offset(w * 0.66, h * 0.34), w * 0.08, const Color(0xFFC4A484));
  }

  void _duck() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.46, h * 0.58),
        width: w * 0.44,
        height: h * 0.26,
      ),
      const Color(0xFFF0D56A),
    );
    circle(Offset(w * 0.68, h * 0.42), w * 0.1, const Color(0xFFF0D56A));
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.8, h * 0.44),
        width: w * 0.14,
        height: h * 0.06,
      ),
      const Color(0xFFF0A56B),
    );
  }

  void _butterfly() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.32, h * 0.4),
        width: w * 0.28,
        height: h * 0.24,
      ),
      const Color(0xFFB79AD4),
    );
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.68, h * 0.4),
        width: w * 0.28,
        height: h * 0.24,
      ),
      const Color(0xFFB79AD4),
    );
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.34, h * 0.62),
        width: w * 0.22,
        height: h * 0.18,
      ),
      const Color(0xFFF0A8C4),
    );
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.66, h * 0.62),
        width: w * 0.22,
        height: h * 0.18,
      ),
      const Color(0xFFF0A8C4),
    );
    roundRect(
      Rect.fromLTWH(w * 0.47, h * 0.32, w * 0.06, h * 0.36),
      w * 0.03,
      const Color(0xFF5C5560),
    );
  }

  void _turtle() {
    oval(
      Rect.fromCenter(center: c, width: w * 0.5, height: h * 0.36),
      const Color(0xFF8FCB9B),
    );
    circle(Offset(w * 0.78, h * 0.5), w * 0.08, const Color(0xFF8FCB9B));
  }

  void _horse() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.42, h * 0.58),
        width: w * 0.48,
        height: h * 0.28,
      ),
      const Color(0xFFC4A484),
    );
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.7, h * 0.4),
        width: w * 0.22,
        height: h * 0.18,
      ),
      const Color(0xFFC4A484),
    );
  }

  void _cow() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.48, h * 0.56),
        width: w * 0.5,
        height: h * 0.3,
      ),
      const Color(0xFFF7F3EE),
    );
    circle(Offset(w * 0.4, h * 0.54), w * 0.07, const Color(0xFF5C5560));
    circle(Offset(w * 0.74, h * 0.42), w * 0.1, const Color(0xFFF7F3EE));
  }

  void _monkey() {
    circle(Offset(w * 0.5, h * 0.5), w * 0.22, const Color(0xFFC4A484));
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.56),
        width: w * 0.28,
        height: h * 0.2,
      ),
      const Color(0xFFF7D2B8),
    );
    circle(Offset(w * 0.3, h * 0.4), w * 0.08, const Color(0xFFC4A484));
    circle(Offset(w * 0.7, h * 0.4), w * 0.08, const Color(0xFFC4A484));
  }

  void _owl() {
    circle(Offset(w * 0.5, h * 0.52), w * 0.24, const Color(0xFFC4A484));
    circle(Offset(w * 0.4, h * 0.48), w * 0.08, const Color(0xFFF7F3EE));
    circle(Offset(w * 0.6, h * 0.48), w * 0.08, const Color(0xFFF7F3EE));
    circle(Offset(w * 0.4, h * 0.48), w * 0.035, const Color(0xFF5C5560));
    circle(Offset(w * 0.6, h * 0.48), w * 0.035, const Color(0xFF5C5560));
  }

  void _teddy() {
    circle(Offset(w * 0.5, h * 0.54), w * 0.2, const Color(0xFFC4A484));
    circle(Offset(w * 0.34, h * 0.34), w * 0.08, const Color(0xFFC4A484));
    circle(Offset(w * 0.66, h * 0.34), w * 0.08, const Color(0xFFC4A484));
    circle(Offset(w * 0.5, h * 0.6), w * 0.06, const Color(0xFFF7D2B8));
  }

  void _block() {
    roundRect(
      Rect.fromLTWH(w * 0.22, h * 0.38, w * 0.28, h * 0.28),
      w * 0.04,
      const Color(0xFFE58B8B),
    );
    roundRect(
      Rect.fromLTWH(w * 0.48, h * 0.3, w * 0.28, h * 0.28),
      w * 0.04,
      const Color(0xFF89B8E0),
    );
    roundRect(
      Rect.fromLTWH(w * 0.36, h * 0.5, w * 0.28, h * 0.28),
      w * 0.04,
      const Color(0xFFF0D56A),
    );
  }

  void _doll() {
    face(Offset(w * 0.5, h * 0.3), w * 0.13);
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.24),
        width: w * 0.32,
        height: h * 0.14,
      ),
      const Color(0xFFF0D56A),
    );
    roundRect(
      Rect.fromLTWH(w * 0.32, h * 0.44, w * 0.36, h * 0.38),
      w * 0.1,
      const Color(0xFFF0A8C4),
    );
  }

  void _modeExplore() {
    final lens = Offset(w * 0.44, h * 0.46);
    circle(lens, w * 0.2, const Color(0xFFF7F3EE));
    canvas.drawCircle(lens, w * 0.17, line(const Color(0xFF5C5560)));
    roundRect(
      Rect.fromLTWH(w * 0.54, h * 0.56, w * 0.07, h * 0.24),
      w * 0.03,
      const Color(0xFF5C5560),
    );
    plus(Offset(w * 0.36, h * 0.36), w * 0.11, w * 0.032, const Color(0xFFF0D56A));
  }

  void _modeMatch() {
    paintCatalog('fruitCherry', scale: 0.96);
  }

  void _modeListen() {
    paintCatalog('musicDrum', scale: 0.96);
    for (var i = 0; i < 3; i++) {
      final r = w * (0.12 + i * 0.05);
      canvas.drawArc(
        Rect.fromCenter(
          center: Offset(w * 0.78, h * 0.38),
          width: r * 2,
          height: r * 2,
        ),
        -0.85,
        1.1,
        false,
        line(const Color(0xFF89B8E0)),
      );
    }
  }

  void _modeColor() {
    paintCatalog('schoolPaint', scale: 0.96);
  }

  void _modePuzzle() {
    paintCatalog('toyPuzzle', scale: 0.96);
  }

  void _modeShoppingList() {
    paintCatalog('dayHomework', cx: 0.46, cy: 0.5, scale: 0.88);
    for (var i = 0; i < 3; i++) {
      final y = h * (0.3 + i * 0.14);
      circle(Offset(w * 0.72, y), w * 0.038, const Color(0xFF8FCB9B));
    }
    paintCatalog('fruitBanana', cx: 0.72, cy: 0.68, scale: 0.36);
  }

  void _modeFindProduct() {
    final mark = line(const Color(0xFFB79AD4));
    mark.strokeWidth = w * 0.1;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.36),
        width: w * 0.34,
        height: w * 0.38,
      ),
      2.6,
      4.8,
      false,
      mark,
    );
    roundRect(
      Rect.fromCenter(
        center: Offset(w * 0.58, h * 0.56),
        width: w * 0.1,
        height: h * 0.14,
      ),
      w * 0.04,
      const Color(0xFFB79AD4),
    );
    circle(Offset(w * 0.5, h * 0.74), w * 0.055, const Color(0xFFF0D56A));
  }

  void _modePutInCart() {
    roundRect(
      Rect.fromLTWH(w * 0.18, h * 0.32, w * 0.64, h * 0.38),
      w * 0.1,
      const Color(0xFF89B8E0),
    );
    roundRect(
      Rect.fromLTWH(w * 0.14, h * 0.22, w * 0.24, h * 0.14),
      w * 0.05,
      const Color(0xFF5C5560),
    );
    circle(Offset(w * 0.3, h * 0.78), w * 0.08, const Color(0xFF5C5560));
    circle(Offset(w * 0.7, h * 0.78), w * 0.08, const Color(0xFF5C5560));
    paintCatalog('fruitApple', cx: 0.44, cy: 0.48, scale: 0.4);
    paintCatalog('fruitBanana', cx: 0.58, cy: 0.44, scale: 0.34);
  }

  void _modeSortProducts() {
    roundRect(
      Rect.fromLTWH(w * 0.1, h * 0.46, w * 0.34, h * 0.32),
      w * 0.1,
      const Color(0xFF89B8E0),
    );
    roundRect(
      Rect.fromLTWH(w * 0.56, h * 0.46, w * 0.34, h * 0.32),
      w * 0.1,
      const Color(0xFFC7B4F0),
    );
    paintCatalog('fruitApple', cx: 0.26, cy: 0.42, scale: 0.48);
    paintCatalog('vegCarrot', cx: 0.74, cy: 0.42, scale: 0.48);
  }

  void _modeMemory() {
    roundRect(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.52),
        width: w * 0.62,
        height: h * 0.62,
      ),
      w * 0.12,
      const Color(0xFFB79AD4),
    );
    roundRect(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.52),
        width: w * 0.52,
        height: h * 0.52,
      ),
      w * 0.1,
      const Color(0xFFF7F3EE),
    );
    circle(Offset(w * 0.5, h * 0.52), w * 0.14, const Color(0xFFF0D56A));
  }

  void _modeColorMatch() {
    const segments = <Color>[
      Color(0xFFE58B8B),
      Color(0xFFF0A56B),
      Color(0xFFF0D56A),
      Color(0xFF8FCB9B),
      Color(0xFF89B8E0),
      Color(0xFFB79AD4),
    ];
    final center = Offset(w * 0.5, h * 0.52);
    final radius = w * 0.28;
    const sweep = 3.14159 / 3;
    for (var i = 0; i < segments.length; i++) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        -1.5708 + i * sweep,
        sweep,
        true,
        Paint()..color = segments[i],
      );
    }
    circle(center, w * 0.06, const Color(0xFFF7F3EE));
  }

  void _modeCountProducts() {
    paintCatalog('fruitApple', cx: 0.28, cy: 0.52, scale: 0.58);
    paintCatalog('fruitApple', cx: 0.5, cy: 0.52, scale: 0.58);
    paintCatalog('fruitApple', cx: 0.72, cy: 0.52, scale: 0.58);
    roundRect(
      Rect.fromLTWH(w * 0.36, h * 0.72, w * 0.28, h * 0.12),
      w * 0.04,
      const Color(0xFFF0D56A),
    );
  }

  void _modeCheckout() {
    roundRect(
      Rect.fromLTWH(w * 0.2, h * 0.28, w * 0.6, h * 0.44),
      w * 0.1,
      const Color(0xFF89B8E0),
    );
    roundRect(
      Rect.fromLTWH(w * 0.28, h * 0.36, w * 0.44, h * 0.14),
      w * 0.04,
      const Color(0xFF8FCB9B),
    );
    roundRect(
      Rect.fromLTWH(w * 0.34, h * 0.58, w * 0.32, h * 0.08),
      w * 0.03,
      const Color(0xFFF7F3EE),
    );
    circle(Offset(w * 0.72, h * 0.68), w * 0.07, const Color(0xFFF0D56A));
    circle(Offset(w * 0.58, h * 0.72), w * 0.07, const Color(0xFFF0D56A));
  }

  void _puzzle() {
    roundRect(
      Rect.fromLTWH(w * 0.18, h * 0.22, w * 0.3, h * 0.3),
      w * 0.06,
      const Color(0xFF89B8E0),
    );
    roundRect(
      Rect.fromLTWH(w * 0.5, h * 0.22, w * 0.3, h * 0.3),
      w * 0.06,
      const Color(0xFFE58B8B),
    );
    roundRect(
      Rect.fromLTWH(w * 0.18, h * 0.54, w * 0.3, h * 0.3),
      w * 0.06,
      const Color(0xFFF0D56A),
    );
    roundRect(
      Rect.fromLTWH(w * 0.5, h * 0.54, w * 0.3, h * 0.3),
      w * 0.06,
      const Color(0xFF8FCB9B),
    );
  }

  void _kite() {
    final kite = Path()
      ..addPolygon([
        Offset(w * 0.5, h * 0.14),
        Offset(w * 0.78, h * 0.46),
        Offset(w * 0.5, h * 0.62),
        Offset(w * 0.22, h * 0.46),
      ], true);
    blob(kite, const Color(0xFF89B8E0));
    canvas.drawLine(
      Offset(w * 0.5, h * 0.62),
      Offset(w * 0.42, h * 0.84),
      line(const Color(0xFFE58B8B)),
    );
  }

  void _drum() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.38),
        width: w * 0.56,
        height: h * 0.18,
      ),
      const Color(0xFFE58B8B),
    );
    roundRect(
      Rect.fromLTWH(w * 0.22, h * 0.38, w * 0.56, h * 0.28),
      w * 0.04,
      const Color(0xFFE58B8B),
    );
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.66),
        width: w * 0.56,
        height: h * 0.16,
      ),
      const Color(0xFFE07A7A),
    );
  }

  void _yoyo() {
    circle(Offset(w * 0.38, h * 0.52), w * 0.16, const Color(0xFF89B8E0));
    circle(Offset(w * 0.58, h * 0.52), w * 0.16, const Color(0xFFE58B8B));
    canvas.drawLine(
      Offset(w * 0.48, h * 0.36),
      Offset(w * 0.48, h * 0.16),
      line(const Color(0xFF5C5560)),
    );
  }

  void _robot() {
    roundRect(
      Rect.fromLTWH(w * 0.3, h * 0.16, w * 0.4, h * 0.28),
      w * 0.06,
      const Color(0xFFB7B2B8),
    );
    circle(Offset(w * 0.4, h * 0.3), w * 0.045, const Color(0xFF89B8E0));
    circle(Offset(w * 0.6, h * 0.3), w * 0.045, const Color(0xFF89B8E0));
    roundRect(
      Rect.fromLTWH(w * 0.28, h * 0.46, w * 0.44, h * 0.32),
      w * 0.06,
      const Color(0xFFB7B2B8),
    );
  }

  void _balloon() {
    oval(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.4),
        width: w * 0.36,
        height: h * 0.44,
      ),
      const Color(0xFFE58B8B),
    );
    canvas.drawLine(
      Offset(w * 0.5, h * 0.62),
      Offset(w * 0.5, h * 0.86),
      line(const Color(0xFF5C5560)),
    );
  }

  void _top() {
    final top = Path()
      ..moveTo(w * 0.5, h * 0.18)
      ..lineTo(w * 0.78, h * 0.48)
      ..lineTo(w * 0.5, h * 0.84)
      ..lineTo(w * 0.22, h * 0.48)
      ..close();
    blob(top, const Color(0xFF89B8E0));
  }

  void _rope() {
    canvas.drawArc(
      Rect.fromLTWH(w * 0.18, h * 0.28, w * 0.64, h * 0.48),
      math.pi,
      math.pi,
      false,
      line(const Color(0xFFF0A8C4)),
    );
    circle(Offset(w * 0.22, h * 0.52), w * 0.05, const Color(0xFFF0A8C4));
    circle(Offset(w * 0.78, h * 0.52), w * 0.05, const Color(0xFFF0A8C4));
  }

  void _xylophone() {
    final colors = [
      const Color(0xFFE58B8B),
      const Color(0xFFF0A56B),
      const Color(0xFFF0D56A),
      const Color(0xFF8FCB9B),
      const Color(0xFF89B8E0),
    ];
    for (var i = 0; i < colors.length; i++) {
      roundRect(
        Rect.fromLTWH(
          w * (0.16 + i * 0.14),
          h * (0.28 + i * 0.04),
          w * 0.12,
          h * (0.42 - i * 0.04),
        ),
        w * 0.03,
        colors[i],
      );
    }
  }
}
