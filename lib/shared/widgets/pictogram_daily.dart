part of 'pictogram_art.dart';

bool paintDailyPictogram(PictogramPen p, String id) {
  switch (id) {
    case 'emotionHappy':
      _emoji(p, mouth: _Mouth.smile, eyes: _Eyes.open);
    case 'emotionSad':
      _emoji(p, mouth: _Mouth.frown, eyes: _Eyes.open, brows: _Brows.sad);
    case 'emotionAngry':
      _emoji(p, mouth: _Mouth.frown, eyes: _Eyes.open, brows: _Brows.angry, face: const Color(0xFFE58B8B));
    case 'emotionScared':
      _emoji(p, mouth: _Mouth.open, eyes: _Eyes.wide);
    case 'emotionTired':
      _emoji(p, mouth: _Mouth.flat, eyes: _Eyes.tired);
    case 'emotionSurprised':
      _emoji(p, mouth: _Mouth.open, eyes: _Eyes.wide, brows: _Brows.up);
    case 'emotionCalm':
      _emoji(p, mouth: _Mouth.smileSmall, eyes: _Eyes.closed, face: const Color(0xFF8FCB9B));
    case 'emotionExcited':
      _emoji(p, mouth: _Mouth.openSmile, eyes: _Eyes.open, spark: true);
    case 'emotionProud':
      _emoji(p, mouth: _Mouth.smile, eyes: _Eyes.open, star: true);
    case 'emotionShy':
      _emoji(p, mouth: _Mouth.smileSmall, eyes: _Eyes.open, blush: true);
    case 'emotionSick':
      _emoji(p, mouth: _Mouth.wavy, eyes: _Eyes.tired, face: const Color(0xFF8FCB9B));
    case 'emotionHungry':
      _emoji(p, mouth: _Mouth.open, eyes: _Eyes.open, tongue: true);
    case 'emotionLove':
      _emoji(p, mouth: _Mouth.smile, eyes: _Eyes.heart);
    case 'emotionConfused':
      _emoji(p, mouth: _Mouth.wavy, eyes: _Eyes.open, brows: _Brows.uneven);
    case 'emotionSleepy':
      _emoji(p, mouth: _Mouth.flat, eyes: _Eyes.closed, zzz: true);
    case 'bodyHead':
      p.face(Offset(p.w * 0.5, p.h * 0.46), p.w * 0.28);
    case 'bodyEye':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.58, height: p.h * 0.36), const Color(0xFFF7F3EE));
      p.circle(p.c, p.w * 0.14, const Color(0xFF5D7AA3));
      p.circle(p.c.translate(p.w * 0.04, -p.h * 0.03), p.w * 0.045, const Color(0xFFF7F3EE));
    case 'bodyEar':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.32, height: p.h * 0.52), const Color(0xFFF7D2B8));
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.16, height: p.h * 0.3), const Color(0xFFF0A8C4));
    case 'bodyNose':
      p.blob(_triangle(p, p.c, p.w * 0.28, p.h * 0.36), const Color(0xFFF3B89A));
    case 'bodyMouth':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.5, height: p.h * 0.22), const Color(0xFFE58B8B));
      p.oval(Rect.fromCenter(center: p.c.translate(0, p.h * 0.02), width: p.w * 0.32, height: p.h * 0.1), const Color(0xFFF7F3EE));
    case 'bodyHand':
      _hand(p, p.c, p.w * 0.42);
    case 'bodyFoot':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.56, p.h * 0.58), width: p.w * 0.5, height: p.h * 0.28), const Color(0xFFF7D2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.28, p.w * 0.28, p.h * 0.42), p.w * 0.12, const Color(0xFFF7D2B8));
    case 'bodyArm':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.22, height: p.h * 0.7), p.w * 0.11, const Color(0xFFF7D2B8));
      p.circle(Offset(p.w * 0.5, p.h * 0.82), p.w * 0.12, const Color(0xFFF7D2B8));
    case 'bodyLeg':
      p.roundRect(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.42), width: p.w * 0.24, height: p.h * 0.52), p.w * 0.12, const Color(0xFF89B8E0));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.58, p.h * 0.78), width: p.w * 0.36, height: p.h * 0.18), const Color(0xFF5C5560));
    case 'bodyHair':
      p.circle(Offset(p.w * 0.5, p.h * 0.52), p.w * 0.22, const Color(0xFFF7D2B8));
      p.blob(_hairPath(p), const Color(0xFFC4A484));
    case 'bodyBelly':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.18, p.w * 0.44, p.h * 0.22), p.w * 0.1, const Color(0xFF89B8E0));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.58), width: p.w * 0.5, height: p.h * 0.42), const Color(0xFFF7D2B8));
    case 'bodyTooth':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.36, height: p.h * 0.46), p.w * 0.1, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.62, p.w * 0.14, p.h * 0.12), p.w * 0.04, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.52, p.h * 0.62, p.w * 0.14, p.h * 0.12), p.w * 0.04, const Color(0xFFF7F3EE));
    case 'bodyFinger':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.2, height: p.h * 0.62), p.w * 0.1, const Color(0xFFF7D2B8));
    case 'bodyNeck':
      p.circle(Offset(p.w * 0.5, p.h * 0.28), p.w * 0.16, const Color(0xFFF7D2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.4, p.h * 0.4, p.w * 0.2, p.h * 0.22), p.w * 0.08, const Color(0xFFF7D2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.58, p.w * 0.56, p.h * 0.22), p.w * 0.1, const Color(0xFF8FCB9B));
    case 'bodyBack':
      p.circle(Offset(p.w * 0.5, p.h * 0.26), p.w * 0.12, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.38, p.w * 0.44, p.h * 0.42), p.w * 0.16, const Color(0xFF89B8E0));
    case 'clothTshirt':
      _shirt(p, const Color(0xFF89B8E0));
    case 'clothPants':
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.18, p.w * 0.4, p.h * 0.2), p.w * 0.06, const Color(0xFF5D7AA3));
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.34, p.w * 0.16, p.h * 0.48), p.w * 0.06, const Color(0xFF5D7AA3));
      p.roundRect(Rect.fromLTWH(p.w * 0.54, p.h * 0.34, p.w * 0.16, p.h * 0.48), p.w * 0.06, const Color(0xFF5D7AA3));
    case 'clothDress':
      p.circle(Offset(p.w * 0.5, p.h * 0.22), p.w * 0.08, const Color(0xFFF7D2B8));
      p.blob(_triangle(p, Offset(p.w * 0.5, p.h * 0.32), p.w * 0.36, p.h * 0.5), const Color(0xFFF0A8C4));
    case 'clothSocks':
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.18, p.w * 0.22, p.h * 0.42), p.w * 0.1, const Color(0xFFE58B8B));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.58, p.h * 0.66), width: p.w * 0.36, height: p.h * 0.22), const Color(0xFFE58B8B));
    case 'clothShoes':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.56, p.h * 0.58), width: p.w * 0.5, height: p.h * 0.26), const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.36, p.w * 0.28, p.h * 0.28), p.w * 0.08, const Color(0xFFC4A484));
    case 'clothHat':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.62), width: p.w * 0.72, height: p.h * 0.16), const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.22, p.w * 0.44, p.h * 0.38), p.w * 0.16, const Color(0xFFE58B8B));
    case 'clothCoat':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.22, p.w * 0.56, p.h * 0.62), p.w * 0.1, const Color(0xFF5D7AA3));
      p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.28, p.w * 0.16, p.h * 0.42), p.w * 0.08, const Color(0xFF5D7AA3));
      p.roundRect(Rect.fromLTWH(p.w * 0.68, p.h * 0.28, p.w * 0.16, p.h * 0.42), p.w * 0.08, const Color(0xFF5D7AA3));
    case 'clothPajamas':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.16, p.w * 0.44, p.h * 0.36), p.w * 0.08, const Color(0xFFB79AD4));
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.5, p.w * 0.16, p.h * 0.32), p.w * 0.06, const Color(0xFFB79AD4));
      p.roundRect(Rect.fromLTWH(p.w * 0.54, p.h * 0.5, p.w * 0.16, p.h * 0.32), p.w * 0.06, const Color(0xFFB79AD4));
    case 'clothSkirt':
      p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.18, p.w * 0.24, p.h * 0.18), p.w * 0.06, const Color(0xFFF0A8C4));
      p.blob(_triangle(p, Offset(p.w * 0.5, p.h * 0.34), p.w * 0.34, p.h * 0.44), const Color(0xFFF0A8C4));
    case 'clothGloves':
      _hand(p, Offset(p.w * 0.38, p.h * 0.5), p.w * 0.32, const Color(0xFFE58B8B));
      _hand(p, Offset(p.w * 0.64, p.h * 0.5), p.w * 0.32, const Color(0xFF89B8E0));
    case 'clothScarf':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.34, p.w * 0.56, p.h * 0.14), p.w * 0.07, const Color(0xFFF0A56B));
      p.roundRect(Rect.fromLTWH(p.w * 0.58, p.h * 0.42, p.w * 0.14, p.h * 0.36), p.w * 0.06, const Color(0xFFF0A56B));
    case 'clothUndershirt':
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.28, p.w * 0.4, p.h * 0.5), p.w * 0.08, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.16, p.w * 0.1, p.h * 0.18), p.w * 0.04, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.52, p.h * 0.16, p.w * 0.1, p.h * 0.18), p.w * 0.04, const Color(0xFFF7F3EE));
    case 'clothBoots':
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.18, p.w * 0.24, p.h * 0.42), p.w * 0.08, const Color(0xFFC4A484));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.58, p.h * 0.68), width: p.w * 0.42, height: p.h * 0.22), const Color(0xFFC4A484));
    case 'clothSweater':
      _shirt(p, const Color(0xFFE6C25A), thick: true);
    case 'clothRaincoat':
      _shirt(p, const Color(0xFF7DC8C2), thick: true);
      p.circle(Offset(p.w * 0.5, p.h * 0.22), p.w * 0.1, const Color(0xFF7DC8C2));
    case 'careToothbrush':
      p.roundRect(Rect.fromLTWH(p.w * 0.44, p.h * 0.16, p.w * 0.12, p.h * 0.52), p.w * 0.05, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.62, p.w * 0.24, p.h * 0.18), p.w * 0.04, const Color(0xFFF7F3EE));
    case 'careToothpaste':
      p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.22, p.w * 0.24, p.h * 0.52), p.w * 0.08, const Color(0xFF8FCB9B));
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.14, p.w * 0.16, p.h * 0.12), p.w * 0.04, const Color(0xFF8FCB9B));
    case 'careSoap':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.56, height: p.h * 0.28), p.w * 0.12, const Color(0xFFF0A8C4));
    case 'careTowel':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.22, p.w * 0.56, p.h * 0.56), p.w * 0.08, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.22, p.w * 0.56, p.h * 0.1), p.w * 0.04, const Color(0xFF5D7AA3));
    case 'careComb':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.42, p.w * 0.56, p.h * 0.1), p.w * 0.04, const Color(0xFFC4A484));
      for (var i = 0; i < 6; i++) {
        p.roundRect(Rect.fromLTWH(p.w * (0.26 + i * 0.08), p.h * 0.22, p.w * 0.04, p.h * 0.24), p.w * 0.02, const Color(0xFFC4A484));
      }
    case 'careShampoo':
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.28, p.w * 0.32, p.h * 0.5), p.w * 0.1, const Color(0xFFB79AD4));
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.16, p.w * 0.16, p.h * 0.16), p.w * 0.05, const Color(0xFFB79AD4));
    case 'careToilet':
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.16, p.w * 0.4, p.h * 0.28), p.w * 0.08, const Color(0xFFE8EEF4));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.64), width: p.w * 0.5, height: p.h * 0.32), const Color(0xFFE8EEF4));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.64), width: p.w * 0.28, height: p.h * 0.16), const Color(0xFF89B8E0));
    case 'careBath':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.58), width: p.w * 0.7, height: p.h * 0.32), const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.42, p.w * 0.68, p.h * 0.22), p.w * 0.08, const Color(0xFFE8EEF4));
    case 'careTissue':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.38, p.w * 0.44, p.h * 0.36), p.w * 0.08, const Color(0xFFF0A8C4));
      p.roundRect(Rect.fromLTWH(p.w * 0.4, p.h * 0.18, p.w * 0.2, p.h * 0.28), p.w * 0.04, const Color(0xFFF7F3EE));
    case 'careSponge':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.5, height: p.h * 0.34), p.w * 0.1, const Color(0xFFF0D56A));
    case 'careHairbrush':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.38), width: p.w * 0.4, height: p.h * 0.36), const Color(0xFFF0A8C4));
      p.roundRect(Rect.fromLTWH(p.w * 0.44, p.h * 0.5, p.w * 0.12, p.h * 0.32), p.w * 0.05, const Color(0xFFC4A484));
    case 'careSink':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.42, p.w * 0.64, p.h * 0.28), p.w * 0.08, const Color(0xFFE8EEF4));
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.18, p.w * 0.08, p.h * 0.28), p.w * 0.04, const Color(0xFFB7B2B8));
    case 'careLotion':
      p.roundRect(Rect.fromLTWH(p.w * 0.36, p.h * 0.3, p.w * 0.28, p.h * 0.48), p.w * 0.1, const Color(0xFFF3B89A));
      p.circle(Offset(p.w * 0.5, p.h * 0.24), p.w * 0.08, const Color(0xFFF3B89A));
    case 'careBandage':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.62, height: p.h * 0.24), p.w * 0.08, const Color(0xFFF3B89A));
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.2, height: p.h * 0.2), p.w * 0.04, const Color(0xFFF7F3EE));
    case 'careWipes':
      p.roundRect(Rect.fromLTWH(p.w * 0.26, p.h * 0.3, p.w * 0.48, p.h * 0.42), p.w * 0.08, const Color(0xFF7DC8C2));
      p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.18, p.w * 0.24, p.h * 0.18), p.w * 0.04, const Color(0xFFF7F3EE));
    case 'houseTable':
      p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.38, p.w * 0.68, p.h * 0.12), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.24, p.h * 0.5, p.w * 0.08, p.h * 0.28), p.w * 0.03, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.68, p.h * 0.5, p.w * 0.08, p.h * 0.28), p.w * 0.03, const Color(0xFFC4A484));
    case 'houseChair':
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.18, p.w * 0.12, p.h * 0.36), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.48, p.w * 0.38, p.h * 0.1), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.58, p.w * 0.08, p.h * 0.22), p.w * 0.03, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.6, p.h * 0.58, p.w * 0.08, p.h * 0.22), p.w * 0.03, const Color(0xFFC4A484));
    case 'houseBed':
      p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.46, p.w * 0.68, p.h * 0.22), p.w * 0.08, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.32, p.w * 0.18, p.h * 0.16), p.w * 0.06, const Color(0xFFF7F3EE));
    case 'houseLamp':
      p.blob(_triangle(p, Offset(p.w * 0.5, p.h * 0.22), p.w * 0.22, p.h * 0.28), const Color(0xFFF0D56A));
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.48, p.w * 0.08, p.h * 0.26), p.w * 0.03, const Color(0xFFB7B2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.72, p.w * 0.32, p.h * 0.08), p.w * 0.04, const Color(0xFFB7B2B8));
    case 'houseDoor':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.16, p.w * 0.44, p.h * 0.68), p.w * 0.06, const Color(0xFFC4A484));
      p.circle(Offset(p.w * 0.62, p.h * 0.5), p.w * 0.04, const Color(0xFFE6C25A));
    case 'houseWindow':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.2, p.w * 0.56, p.h * 0.56), p.w * 0.06, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.48, p.h * 0.2, p.w * 0.05, p.h * 0.56), p.w * 0.02, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.46, p.w * 0.56, p.h * 0.05), p.w * 0.02, const Color(0xFFF7F3EE));
    case 'houseCup':
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.28, p.w * 0.36, p.h * 0.44), p.w * 0.1, const Color(0xFF89B8E0));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.68, p.h * 0.48), width: p.w * 0.16, height: p.h * 0.2), const Color(0xFF89B8E0));
    case 'housePlate':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.62, height: p.h * 0.42), const Color(0xFFF7F3EE));
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.36, height: p.h * 0.22), const Color(0xFFE8D4B8));
    case 'houseSpoon':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.3), width: p.w * 0.22, height: p.h * 0.26), const Color(0xFFB7B2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.4, p.w * 0.08, p.h * 0.4), p.w * 0.04, const Color(0xFFB7B2B8));
    case 'houseFork':
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.42, p.w * 0.08, p.h * 0.38), p.w * 0.04, const Color(0xFFB7B2B8));
      for (var i = 0; i < 3; i++) {
        p.roundRect(Rect.fromLTWH(p.w * (0.38 + i * 0.1), p.h * 0.18, p.w * 0.06, p.h * 0.28), p.w * 0.03, const Color(0xFFB7B2B8));
      }
    case 'housePillow':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.62, height: p.h * 0.4), p.w * 0.16, const Color(0xFFF0A8C4));
    case 'houseClock':
      p.circle(p.c, p.w * 0.3, const Color(0xFFF7F3EE));
      p.canvas.drawLine(p.c, p.c.translate(0, -p.w * 0.16), p.line(const Color(0xFF5C5560)));
      p.canvas.drawLine(p.c, p.c.translate(p.w * 0.12, p.h * 0.06), p.line(const Color(0xFF5C5560)));
    case 'houseSofa':
      p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.4, p.w * 0.68, p.h * 0.28), p.w * 0.1, const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.12, p.h * 0.32, p.w * 0.16, p.h * 0.28), p.w * 0.08, const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.72, p.h * 0.32, p.w * 0.16, p.h * 0.28), p.w * 0.08, const Color(0xFFE58B8B));
    case 'houseKey':
      p.circle(Offset(p.w * 0.38, p.h * 0.42), p.w * 0.12, const Color(0xFFE6C25A));
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.38, p.w * 0.32, p.h * 0.08), p.w * 0.03, const Color(0xFFE6C25A));
    case 'housePhone':
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.16, p.w * 0.32, p.h * 0.68), p.w * 0.08, const Color(0xFF5C5560));
      p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.22, p.w * 0.24, p.h * 0.46), p.w * 0.04, const Color(0xFF89B8E0));
    case 'mealBread':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.62, height: p.h * 0.36), const Color(0xFFE6C25A));
    case 'mealMilk':
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.22, p.w * 0.32, p.h * 0.56), p.w * 0.08, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.4, p.h * 0.14, p.w * 0.2, p.h * 0.12), p.w * 0.04, const Color(0xFF89B8E0));
    case 'mealEgg':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.36, height: p.h * 0.5), const Color(0xFFF7F3EE));
    case 'mealSoup':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.58), width: p.w * 0.62, height: p.h * 0.28), const Color(0xFFF0A56B));
      p.roundRect(Rect.fromLTWH(p.w * 0.2, p.h * 0.4, p.w * 0.6, p.h * 0.18), p.w * 0.08, const Color(0xFFE8EEF4));
    case 'mealPasta':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.58, height: p.h * 0.36), const Color(0xFFF0D56A));
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.42, p.w * 0.44, p.h * 0.06), p.w * 0.03, const Color(0xFFF3B89A));
    case 'mealRice':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.58), width: p.w * 0.58, height: p.h * 0.26), const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.32, p.w * 0.44, p.h * 0.28), p.w * 0.12, const Color(0xFFF7F3EE));
    case 'mealCheese':
      p.blob(_triangle(p, Offset(p.w * 0.36, p.h * 0.28), p.w * 0.3, p.h * 0.42), const Color(0xFFF0D56A));
      p.circle(Offset(p.w * 0.48, p.h * 0.52), p.w * 0.04, const Color(0xFFE6C25A));
    case 'mealChicken':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.52), width: p.w * 0.5, height: p.h * 0.34), const Color(0xFFF3B89A));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.48, p.w * 0.16, p.h * 0.12), p.w * 0.05, const Color(0xFFF3B89A));
    case 'mealWater':
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.2, p.w * 0.32, p.h * 0.56), p.w * 0.1, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.36, p.h * 0.34, p.w * 0.28, p.h * 0.36), p.w * 0.08, const Color(0xFFBFDFF0));
    case 'mealJuice':
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.22, p.w * 0.32, p.h * 0.54), p.w * 0.1, const Color(0xFFF0A56B));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.24), width: p.w * 0.28, height: p.h * 0.12), const Color(0xFFF0A56B));
    case 'mealYogurt':
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.34, p.w * 0.4, p.h * 0.4), p.w * 0.1, const Color(0xFFF7F3EE));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.36), width: p.w * 0.4, height: p.h * 0.14), const Color(0xFFF0A8C4));
    case 'mealSandwich':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.34, p.w * 0.56, p.h * 0.14), p.w * 0.04, const Color(0xFFE6C25A));
      p.roundRect(Rect.fromLTWH(p.w * 0.24, p.h * 0.46, p.w * 0.52, p.h * 0.1), p.w * 0.04, const Color(0xFF8FCB9B));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.54, p.w * 0.56, p.h * 0.14), p.w * 0.04, const Color(0xFFE6C25A));
    case 'mealCookie':
      p.circle(p.c, p.w * 0.28, const Color(0xFFC4A484));
      p.circle(p.c.translate(-p.w * 0.08, -p.h * 0.04), p.w * 0.04, const Color(0xFF5C5560));
      p.circle(p.c.translate(p.w * 0.1, p.h * 0.06), p.w * 0.035, const Color(0xFF5C5560));
    case 'mealCereal':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.58), width: p.w * 0.6, height: p.h * 0.26), const Color(0xFFF7F3EE));
      p.circle(Offset(p.w * 0.4, p.h * 0.42), p.w * 0.06, const Color(0xFFE6C25A));
      p.circle(Offset(p.w * 0.54, p.h * 0.38), p.w * 0.05, const Color(0xFFF0A56B));
      p.circle(Offset(p.w * 0.62, p.h * 0.46), p.w * 0.055, const Color(0xFFE6C25A));
    case 'mealPizza':
      p.blob(_triangle(p, Offset(p.w * 0.5, p.h * 0.22), p.w * 0.32, p.h * 0.5), const Color(0xFFF0A56B));
      p.circle(Offset(p.w * 0.5, p.h * 0.5), p.w * 0.05, const Color(0xFFE58B8B));
    case 'personMom':
      _person(p, hair: const Color(0xFFC4A484), shirt: const Color(0xFFF0A8C4), hairLong: true);
    case 'personDad':
      _person(p, hair: const Color(0xFF5C5560), shirt: const Color(0xFF89B8E0));
    case 'personSister':
      _person(p, hair: const Color(0xFFE6C25A), shirt: const Color(0xFFB79AD4), pigtails: true, scale: 0.9);
    case 'personBrother':
      _person(p, hair: const Color(0xFFC4A484), shirt: const Color(0xFF8FCB9B), cap: true, scale: 0.9);
    case 'personBaby':
      _person(p, hair: const Color(0xFFF0D56A), shirt: const Color(0xFFF3B89A), scale: 0.7, y: 0.08);
    case 'personGrandma':
      _person(p, hair: const Color(0xFFB7B2B8), shirt: const Color(0xFF7DC8C2), bun: true);
    case 'personGrandpa':
      _person(p, hair: const Color(0xFFB7B2B8), shirt: const Color(0xFF5D7AA3), bald: true, mustache: true);
    case 'personFriend':
      _person(p, hair: const Color(0xFFC4A484), shirt: const Color(0xFFF0D56A), wave: true);
    case 'personBoy':
      _person(p, hair: const Color(0xFF5C5560), shirt: const Color(0xFF89B8E0), scale: 0.86);
    case 'personGirl':
      _person(p, hair: const Color(0xFFC4A484), shirt: const Color(0xFFE58B8B), bow: true, scale: 0.86);
    case 'personFamily':
      _person(p, hair: const Color(0xFF5C5560), shirt: const Color(0xFF89B8E0), x: -0.16, scale: 0.72);
      _person(p, hair: const Color(0xFFC4A484), shirt: const Color(0xFFF0A8C4), x: 0.16, scale: 0.72);
    case 'personMe':
      _person(p, hair: const Color(0xFFC4A484), shirt: const Color(0xFFF0D56A));
      p.plus(Offset(p.w * 0.5, p.h * 0.62), p.w * 0.16, p.w * 0.05, const Color(0xFFE58B8B));
    case 'personTeacher':
      _person(p, hair: const Color(0xFFC4A484), shirt: const Color(0xFF8FCB9B));
      p.roundRect(Rect.fromLTWH(p.w * 0.62, p.h * 0.58, p.w * 0.18, p.h * 0.16), p.w * 0.03, const Color(0xFFE58B8B));
    case 'personNeighbor':
      _person(p, hair: const Color(0xFF5C5560), shirt: const Color(0xFFF0A56B), x: 0.08);
      p.roundRect(Rect.fromLTWH(p.w * 0.12, p.h * 0.62, p.w * 0.28, p.h * 0.08), p.w * 0.02, const Color(0xFFC4A484));
    case 'personChild':
      _person(p, hair: const Color(0xFFE6C25A), shirt: const Color(0xFF7DC8C2), scale: 0.78, y: 0.06);
    case 'placeHome':
      p.blob(_triangle(p, Offset(p.w * 0.5, p.h * 0.16), p.w * 0.4, p.h * 0.28), const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.24, p.h * 0.4, p.w * 0.52, p.h * 0.4), p.w * 0.04, const Color(0xFFF3B89A));
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.56, p.w * 0.16, p.h * 0.24), p.w * 0.03, const Color(0xFFC4A484));
    case 'placeSchool':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.34, p.w * 0.64, p.h * 0.46), p.w * 0.06, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.16, p.w * 0.16, p.h * 0.22), p.w * 0.04, const Color(0xFFE58B8B));
    case 'placePark':
      p.circle(Offset(p.w * 0.38, p.h * 0.4), p.w * 0.16, const Color(0xFF8FCB9B));
      p.circle(Offset(p.w * 0.58, p.h * 0.34), p.w * 0.18, const Color(0xFF8FCB9B));
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.48, p.w * 0.08, p.h * 0.28), p.w * 0.03, const Color(0xFFC4A484));
    case 'placeStore':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.32, p.w * 0.64, p.h * 0.48), p.w * 0.06, const Color(0xFFF0A56B));
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.22, p.w * 0.64, p.h * 0.14), p.w * 0.04, const Color(0xFFE58B8B));
    case 'placeHospital':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.28, p.w * 0.56, p.h * 0.5), p.w * 0.06, const Color(0xFFF7F3EE));
      p.plus(p.c, p.w * 0.28, p.w * 0.1, const Color(0xFFE45B6A));
    case 'placeToilet':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.18, p.w * 0.44, p.h * 0.64), p.w * 0.08, const Color(0xFF89B8E0));
      p.circle(Offset(p.w * 0.5, p.h * 0.4), p.w * 0.08, const Color(0xFFF7F3EE));
    case 'placePlayground':
      p.circle(Offset(p.w * 0.32, p.h * 0.58), p.w * 0.12, const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.28, p.w * 0.1, p.h * 0.44), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.28, p.w * 0.32, p.h * 0.08), p.w * 0.04, const Color(0xFFC4A484));
    case 'placeLibrary':
      p.roundRect(Rect.fromLTWH(p.w * 0.2, p.h * 0.28, p.w * 0.6, p.h * 0.48), p.w * 0.06, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.38, p.w * 0.12, p.h * 0.28), p.w * 0.03, const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.44, p.h * 0.38, p.w * 0.12, p.h * 0.28), p.w * 0.03, const Color(0xFF89B8E0));
    case 'placeRestaurant':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.34, p.w * 0.56, p.h * 0.42), p.w * 0.08, const Color(0xFFF3B89A));
      p.circle(Offset(p.w * 0.5, p.h * 0.28), p.w * 0.08, const Color(0xFFE58B8B));
    case 'placeBeach':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.7), width: p.w * 0.8, height: p.h * 0.22), const Color(0xFFF0D56A));
      p.circle(Offset(p.w * 0.28, p.h * 0.3), p.w * 0.1, const Color(0xFFF0D56A));
    case 'placeZoo':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.48, p.w * 0.64, p.h * 0.22), p.w * 0.04, const Color(0xFFC4A484));
      p.circle(Offset(p.w * 0.5, p.h * 0.36), p.w * 0.14, const Color(0xFFF0A56B));
    case 'placeFarm':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.42, p.w * 0.56, p.h * 0.32), p.w * 0.06, const Color(0xFFE58B8B));
      p.blob(_triangle(p, Offset(p.w * 0.5, p.h * 0.2), p.w * 0.32, p.h * 0.26), const Color(0xFFE07A7A));
    case 'placeBusStop':
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.22, p.w * 0.1, p.h * 0.56), p.w * 0.04, const Color(0xFFB7B2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.16, p.w * 0.4, p.h * 0.22), p.w * 0.06, const Color(0xFF89B8E0));
    case 'placePool':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.72, height: p.h * 0.36), const Color(0xFF89B8E0));
    case 'placePharmacy':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.26, p.w * 0.56, p.h * 0.5), p.w * 0.08, const Color(0xFF8FCB9B));
      p.plus(p.c, p.w * 0.28, p.w * 0.1, const Color(0xFFF7F3EE));
    case 'weatherSunny':
      p.circle(p.c, p.w * 0.2, const Color(0xFFF0D56A));
      for (var i = 0; i < 8; i++) {
        final a = i * math.pi / 4;
        p.canvas.drawLine(
          p.c.translate(math.cos(a) * p.w * 0.26, math.sin(a) * p.w * 0.26),
          p.c.translate(math.cos(a) * p.w * 0.36, math.sin(a) * p.w * 0.36),
          p.line(const Color(0xFFF0D56A)),
        );
      }
    case 'weatherRainy':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.36), width: p.w * 0.56, height: p.h * 0.28), const Color(0xFFB7B2B8));
      for (var i = 0; i < 3; i++) {
        p.roundRect(Rect.fromLTWH(p.w * (0.34 + i * 0.12), p.h * 0.56, p.w * 0.05, p.h * 0.16), p.w * 0.02, const Color(0xFF89B8E0));
      }
    case 'weatherCloudy':
      p.circle(Offset(p.w * 0.38, p.h * 0.52), p.w * 0.14, const Color(0xFFB7B2B8));
      p.circle(Offset(p.w * 0.52, p.h * 0.42), p.w * 0.18, const Color(0xFFB7B2B8));
      p.circle(Offset(p.w * 0.66, p.h * 0.52), p.w * 0.14, const Color(0xFFB7B2B8));
    case 'weatherSnowy':
      p.circle(p.c, p.w * 0.08, const Color(0xFF89B8E0));
      for (var i = 0; i < 6; i++) {
        final a = i * math.pi / 3;
        p.canvas.drawLine(
          p.c,
          p.c.translate(math.cos(a) * p.w * 0.28, math.sin(a) * p.w * 0.28),
          p.line(const Color(0xFF89B8E0)),
        );
      }
    case 'weatherWindy':
      p.canvas.drawArc(Rect.fromLTWH(p.w * 0.22, p.h * 0.28, p.w * 0.5, p.h * 0.2), 0, math.pi, false, p.line(const Color(0xFF89B8E0)));
      p.canvas.drawArc(Rect.fromLTWH(p.w * 0.28, p.h * 0.48, p.w * 0.48, p.h * 0.18), 0, math.pi, false, p.line(const Color(0xFF89B8E0)));
    case 'weatherStormy':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.36), width: p.w * 0.56, height: p.h * 0.26), const Color(0xFF5C5560));
      p.blob(_bolt(p), const Color(0xFFF0D56A));
    case 'weatherRainbow':
      p.canvas.drawArc(Rect.fromLTWH(p.w * 0.16, p.h * 0.28, p.w * 0.68, p.h * 0.5), math.pi, math.pi, false, p.line(const Color(0xFFE58B8B)));
      p.canvas.drawArc(Rect.fromLTWH(p.w * 0.22, p.h * 0.34, p.w * 0.56, p.h * 0.4), math.pi, math.pi, false, p.line(const Color(0xFFF0D56A)));
      p.canvas.drawArc(Rect.fromLTWH(p.w * 0.28, p.h * 0.4, p.w * 0.44, p.h * 0.3), math.pi, math.pi, false, p.line(const Color(0xFF89B8E0)));
    case 'weatherHot':
      p.circle(Offset(p.w * 0.5, p.h * 0.38), p.w * 0.18, const Color(0xFFF0A56B));
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.54, p.w * 0.08, p.h * 0.22), p.w * 0.04, const Color(0xFFE58B8B));
    case 'weatherCold':
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.18, p.w * 0.16, p.h * 0.46), p.w * 0.08, const Color(0xFF89B8E0));
      p.circle(Offset(p.w * 0.5, p.h * 0.72), p.w * 0.12, const Color(0xFFE58B8B));
    case 'weatherFoggy':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.32, p.w * 0.64, p.h * 0.08), p.w * 0.04, const Color(0xFFB7B2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.26, p.h * 0.46, p.w * 0.52, p.h * 0.08), p.w * 0.04, const Color(0xFFB7B2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.2, p.h * 0.6, p.w * 0.6, p.h * 0.08), p.w * 0.04, const Color(0xFFB7B2B8));
    case 'weatherMoon':
      p.circle(p.c, p.w * 0.26, const Color(0xFFF0D56A));
      p.circle(p.c.translate(p.w * 0.1, -p.h * 0.04), p.w * 0.2, const Color(0xFF5D7AA3));
    case 'weatherStars':
      _star(p, Offset(p.w * 0.36, p.h * 0.4), p.w * 0.12, const Color(0xFFF0D56A));
      _star(p, Offset(p.w * 0.64, p.h * 0.52), p.w * 0.09, const Color(0xFFF0D56A));
      _star(p, Offset(p.w * 0.5, p.h * 0.28), p.w * 0.07, const Color(0xFFF0D56A));
    case 'weatherSunrise':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.62), width: p.w * 0.7, height: p.h * 0.22), const Color(0xFFF3B89A));
      p.circle(Offset(p.w * 0.5, p.h * 0.48), p.w * 0.16, const Color(0xFFF0A56B));
    case 'weatherLightning':
      p.blob(_bolt(p), const Color(0xFFF0D56A));
    case 'weatherUmbrella':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.4), width: p.w * 0.64, height: p.h * 0.32), const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.4, p.w * 0.64, p.h * 0.08), p.w * 0.02, const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.48, p.h * 0.44, p.w * 0.06, p.h * 0.32), p.w * 0.03, const Color(0xFF5C5560));
    case 'actionEat':
      _person(p, hair: const Color(0xFFC4A484), shirt: const Color(0xFF89B8E0), scale: 0.8, y: -0.04);
      p.circle(Offset(p.w * 0.72, p.h * 0.58), p.w * 0.08, const Color(0xFFE58B8B));
    case 'actionDrink':
      _person(p, hair: const Color(0xFFC4A484), shirt: const Color(0xFF8FCB9B), scale: 0.8);
      p.roundRect(Rect.fromLTWH(p.w * 0.66, p.h * 0.46, p.w * 0.12, p.h * 0.2), p.w * 0.04, const Color(0xFF89B8E0));
    case 'actionSleep':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.52, p.w * 0.64, p.h * 0.18), p.w * 0.08, const Color(0xFF89B8E0));
      p.circle(Offset(p.w * 0.32, p.h * 0.46), p.w * 0.1, const Color(0xFFF7D2B8));
    case 'actionWashHands':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.62), width: p.w * 0.5, height: p.h * 0.2), const Color(0xFF89B8E0));
      _hand(p, Offset(p.w * 0.4, p.h * 0.42), p.w * 0.22);
      _hand(p, Offset(p.w * 0.6, p.h * 0.42), p.w * 0.22);
    case 'actionBrushTeeth':
      p.face(Offset(p.w * 0.42, p.h * 0.42), p.w * 0.16);
      p.roundRect(Rect.fromLTWH(p.w * 0.58, p.h * 0.4, p.w * 0.28, p.h * 0.08), p.w * 0.03, const Color(0xFF89B8E0));
    case 'actionDress':
      _person(p, hair: const Color(0xFFC4A484), shirt: const Color(0xFFF0A8C4), scale: 0.82);
      p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.5, p.w * 0.16, p.h * 0.2), p.w * 0.04, const Color(0xFF89B8E0));
    case 'actionPlay':
      _person(p, hair: const Color(0xFFE6C25A), shirt: const Color(0xFF7DC8C2), scale: 0.78, y: 0.02);
      p.circle(Offset(p.w * 0.74, p.h * 0.7), p.w * 0.08, const Color(0xFFE58B8B));
    case 'actionWalk':
      _person(p, hair: const Color(0xFF5C5560), shirt: const Color(0xFFF0A56B), scale: 0.82, x: -0.04);
      p.roundRect(Rect.fromLTWH(p.w * 0.58, p.h * 0.7, p.w * 0.18, p.h * 0.08), p.w * 0.04, const Color(0xFF5C5560));
    case 'actionSit':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.58, p.w * 0.44, p.h * 0.12), p.w * 0.04, const Color(0xFFC4A484));
      _person(p, hair: const Color(0xFFC4A484), shirt: const Color(0xFFB79AD4), scale: 0.7, y: -0.04);
    case 'actionRead':
      _person(p, hair: const Color(0xFFC4A484), shirt: const Color(0xFF8FCB9B), scale: 0.78);
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.62, p.w * 0.32, p.h * 0.12), p.w * 0.03, const Color(0xFFE58B8B));
    case 'actionWrite':
      _person(p, hair: const Color(0xFF5C5560), shirt: const Color(0xFF89B8E0), scale: 0.78);
      p.roundRect(Rect.fromLTWH(p.w * 0.62, p.h * 0.58, p.w * 0.18, p.h * 0.06), p.w * 0.02, const Color(0xFF5C5560));
    case 'actionHug':
      _person(p, hair: const Color(0xFFC4A484), shirt: const Color(0xFFF0A8C4), x: -0.12, scale: 0.72);
      _person(p, hair: const Color(0xFF5C5560), shirt: const Color(0xFF89B8E0), x: 0.12, scale: 0.72);
    case 'actionWave':
      _person(p, hair: const Color(0xFFE6C25A), shirt: const Color(0xFF7DC8C2), wave: true, scale: 0.86);
    case 'actionListen':
      _person(p, hair: const Color(0xFFC4A484), shirt: const Color(0xFFB79AD4), scale: 0.82);
      p.circle(Offset(p.w * 0.78, p.h * 0.4), p.w * 0.06, const Color(0xFFF0D56A));
    case 'actionHelp':
      _person(p, hair: const Color(0xFF5C5560), shirt: const Color(0xFF8FCB9B), scale: 0.8, x: -0.1);
      p.plus(Offset(p.w * 0.72, p.h * 0.42), p.w * 0.18, p.w * 0.06, const Color(0xFFE45B6A));
    default:
      return false;
  }
  return true;
}

enum _Mouth { smile, smileSmall, openSmile, frown, flat, open, wavy }

enum _Eyes { open, wide, tired, closed, heart }

enum _Brows { none, sad, angry, up, uneven }

void _emoji(
  PictogramPen p, {
  required _Mouth mouth,
  required _Eyes eyes,
  _Brows brows = _Brows.none,
  Color face = const Color(0xFFF0D56A),
  bool blush = false,
  bool spark = false,
  bool star = false,
  bool tongue = false,
  bool zzz = false,
}) {
  p.circle(p.c, p.w * 0.32, face);
  final eyeY = p.h * 0.44;
  switch (eyes) {
    case _Eyes.open:
      p.circle(Offset(p.w * 0.38, eyeY), p.w * 0.045, const Color(0xFF5A4A52));
      p.circle(Offset(p.w * 0.62, eyeY), p.w * 0.045, const Color(0xFF5A4A52));
    case _Eyes.wide:
      p.circle(Offset(p.w * 0.38, eyeY), p.w * 0.07, const Color(0xFFF7F3EE));
      p.circle(Offset(p.w * 0.62, eyeY), p.w * 0.07, const Color(0xFFF7F3EE));
      p.circle(Offset(p.w * 0.38, eyeY), p.w * 0.035, const Color(0xFF5A4A52));
      p.circle(Offset(p.w * 0.62, eyeY), p.w * 0.035, const Color(0xFF5A4A52));
    case _Eyes.tired:
      p.canvas.drawLine(Offset(p.w * 0.3, eyeY), Offset(p.w * 0.44, eyeY), p.line(const Color(0xFF5A4A52)));
      p.canvas.drawLine(Offset(p.w * 0.56, eyeY), Offset(p.w * 0.7, eyeY), p.line(const Color(0xFF5A4A52)));
    case _Eyes.closed:
      p.canvas.drawArc(Rect.fromCircle(center: Offset(p.w * 0.38, eyeY), radius: p.w * 0.05), 0, math.pi, false, p.line(const Color(0xFF5A4A52)));
      p.canvas.drawArc(Rect.fromCircle(center: Offset(p.w * 0.62, eyeY), radius: p.w * 0.05), 0, math.pi, false, p.line(const Color(0xFF5A4A52)));
    case _Eyes.heart:
      p.circle(Offset(p.w * 0.36, eyeY), p.w * 0.05, const Color(0xFFE45B6A));
      p.circle(Offset(p.w * 0.64, eyeY), p.w * 0.05, const Color(0xFFE45B6A));
  }
  final mouthPaint = p.line(const Color(0xFF5A4A52));
  switch (mouth) {
    case _Mouth.smile:
      p.canvas.drawArc(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.54), width: p.w * 0.28, height: p.h * 0.2), 0.2, math.pi - 0.4, false, mouthPaint);
    case _Mouth.smileSmall:
      p.canvas.drawArc(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.56), width: p.w * 0.18, height: p.h * 0.12), 0.2, math.pi - 0.4, false, mouthPaint);
    case _Mouth.openSmile:
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.6), width: p.w * 0.22, height: p.h * 0.16), const Color(0xFF5A4A52));
    case _Mouth.frown:
      p.canvas.drawArc(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.66), width: p.w * 0.26, height: p.h * 0.16), math.pi + 0.2, math.pi - 0.4, false, mouthPaint);
    case _Mouth.flat:
      p.canvas.drawLine(Offset(p.w * 0.4, p.h * 0.6), Offset(p.w * 0.6, p.h * 0.6), mouthPaint);
    case _Mouth.open:
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.6), width: p.w * 0.16, height: p.h * 0.18), const Color(0xFF5A4A52));
    case _Mouth.wavy:
      p.canvas.drawArc(Rect.fromLTWH(p.w * 0.38, p.h * 0.56, p.w * 0.12, p.h * 0.08), 0, math.pi, false, mouthPaint);
      p.canvas.drawArc(Rect.fromLTWH(p.w * 0.5, p.h * 0.56, p.w * 0.12, p.h * 0.08), math.pi, math.pi, false, mouthPaint);
  }
  if (brows == _Brows.angry) {
    p.canvas.drawLine(Offset(p.w * 0.3, p.h * 0.34), Offset(p.w * 0.44, p.h * 0.38), mouthPaint);
    p.canvas.drawLine(Offset(p.w * 0.7, p.h * 0.34), Offset(p.w * 0.56, p.h * 0.38), mouthPaint);
  } else if (brows == _Brows.sad) {
    p.canvas.drawLine(Offset(p.w * 0.3, p.h * 0.38), Offset(p.w * 0.44, p.h * 0.34), mouthPaint);
    p.canvas.drawLine(Offset(p.w * 0.7, p.h * 0.38), Offset(p.w * 0.56, p.h * 0.34), mouthPaint);
  } else if (brows == _Brows.up) {
    p.canvas.drawLine(Offset(p.w * 0.3, p.h * 0.34), Offset(p.w * 0.44, p.h * 0.32), mouthPaint);
    p.canvas.drawLine(Offset(p.w * 0.56, p.h * 0.32), Offset(p.w * 0.7, p.h * 0.34), mouthPaint);
  } else if (brows == _Brows.uneven) {
    p.canvas.drawLine(Offset(p.w * 0.3, p.h * 0.36), Offset(p.w * 0.44, p.h * 0.34), mouthPaint);
    p.canvas.drawLine(Offset(p.w * 0.56, p.h * 0.3), Offset(p.w * 0.7, p.h * 0.38), mouthPaint);
  }
  if (blush) {
    p.circle(Offset(p.w * 0.3, p.h * 0.54), p.w * 0.05, const Color(0xFFF0A8C4));
    p.circle(Offset(p.w * 0.7, p.h * 0.54), p.w * 0.05, const Color(0xFFF0A8C4));
  }
  if (tongue) {
    p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.66), width: p.w * 0.1, height: p.h * 0.08), const Color(0xFFE58B8B));
  }
  if (spark) {
    p.circle(Offset(p.w * 0.18, p.h * 0.28), p.w * 0.04, const Color(0xFFF7F3EE));
    p.circle(Offset(p.w * 0.82, p.h * 0.24), p.w * 0.035, const Color(0xFFF7F3EE));
  }
  if (star) {
    _star(p, Offset(p.w * 0.78, p.h * 0.26), p.w * 0.08, const Color(0xFFF0D56A));
  }
  if (zzz) {
    p.roundRect(Rect.fromLTWH(p.w * 0.7, p.h * 0.18, p.w * 0.12, p.h * 0.06), p.w * 0.02, const Color(0xFF89B8E0));
  }
}

void _person(
  PictogramPen p, {
  required Color hair,
  required Color shirt,
  bool hairLong = false,
  bool pigtails = false,
  bool cap = false,
  bool bun = false,
  bool bald = false,
  bool mustache = false,
  bool bow = false,
  bool wave = false,
  double scale = 1,
  double x = 0,
  double y = 0,
}) {
  final ox = p.w * x;
  final oy = p.h * y;
  final cx = p.w * 0.5 + ox;
  final head = Offset(cx, p.h * 0.3 * scale + p.h * 0.12 * (1 - scale) + oy);
  final r = p.w * 0.11 * scale;
  if (!bald) {
    p.circle(head.translate(0, -r * 0.2), r * 1.15, hair);
  }
  if (hairLong) {
    p.oval(Rect.fromCenter(center: head.translate(0, r * 0.8), width: r * 2.2, height: r * 1.6), hair);
  }
  if (pigtails) {
    p.circle(head.translate(-r * 1.3, 0), r * 0.45, hair);
    p.circle(head.translate(r * 1.3, 0), r * 0.45, hair);
  }
  if (bun) {
    p.circle(head.translate(0, -r * 1.15), r * 0.4, hair);
  }
  p.face(head, r);
  if (cap) {
    p.roundRect(Rect.fromCenter(center: head.translate(0, -r * 0.9), width: r * 2.1, height: r * 0.7), r * 0.3, const Color(0xFFE58B8B));
  }
  if (bow) {
    p.circle(head.translate(r * 0.9, -r * 0.7), r * 0.28, const Color(0xFFE58B8B));
  }
  if (mustache) {
    p.oval(Rect.fromCenter(center: head.translate(0, r * 0.45), width: r * 1.1, height: r * 0.25), const Color(0xFFB7B2B8));
  }
  p.roundRect(
    Rect.fromCenter(center: Offset(cx, head.dy + r * 2.4), width: r * 2.6, height: r * 2.8),
    r * 0.7,
    shirt,
  );
  if (wave) {
    p.roundRect(Rect.fromLTWH(cx + r * 1.2, head.dy + r * 0.8, r * 0.7, r * 1.6), r * 0.3, const Color(0xFFF7D2B8));
  }
}

void _shirt(PictogramPen p, Color color, {bool thick = false}) {
  p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.28, p.w * 0.44, p.h * (thick ? 0.5 : 0.44)), p.w * 0.08, color);
  p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.3, p.w * 0.16, p.h * 0.28), p.w * 0.08, color);
  p.roundRect(Rect.fromLTWH(p.w * 0.68, p.h * 0.3, p.w * 0.16, p.h * 0.28), p.w * 0.08, color);
}

void _hand(PictogramPen p, Offset center, double size, [Color color = const Color(0xFFF7D2B8)]) {
  p.circle(center, size * 0.38, color);
  for (var i = 0; i < 4; i++) {
    p.roundRect(
      Rect.fromCenter(
        center: center.translate((i - 1.5) * size * 0.18, -size * 0.42),
        width: size * 0.14,
        height: size * 0.42,
      ),
      size * 0.07,
      color,
    );
  }
}

Path _triangle(PictogramPen p, Offset top, double halfW, double height) {
  return Path()
    ..moveTo(top.dx, top.dy)
    ..lineTo(top.dx + halfW, top.dy + height)
    ..lineTo(top.dx - halfW, top.dy + height)
    ..close();
}

Path _hairPath(PictogramPen p) {
  final path = Path();
  path.addOval(Rect.fromCircle(center: Offset(p.w * 0.38, p.h * 0.34), radius: p.w * 0.14));
  path.addOval(Rect.fromCircle(center: Offset(p.w * 0.5, p.h * 0.26), radius: p.w * 0.16));
  path.addOval(Rect.fromCircle(center: Offset(p.w * 0.64, p.h * 0.34), radius: p.w * 0.14));
  return path;
}

Path _bolt(PictogramPen p) {
  return Path()
    ..moveTo(p.w * 0.58, p.h * 0.2)
    ..lineTo(p.w * 0.4, p.h * 0.48)
    ..lineTo(p.w * 0.52, p.h * 0.48)
    ..lineTo(p.w * 0.42, p.h * 0.8)
    ..lineTo(p.w * 0.66, p.h * 0.44)
    ..lineTo(p.w * 0.52, p.h * 0.44)
    ..close();
}

void _star(PictogramPen p, Offset center, double radius, Color color) {
  final path = Path();
  for (var i = 0; i < 10; i++) {
    final r = i.isEven ? radius : radius * 0.45;
    final a = -math.pi / 2 + i * math.pi / 5;
    final point = Offset(center.dx + r * math.cos(a), center.dy + r * math.sin(a));
    if (i == 0) {
      path.moveTo(point.dx, point.dy);
    } else {
      path.lineTo(point.dx, point.dy);
    }
  }
  path.close();
  p.blob(path, color);
}
