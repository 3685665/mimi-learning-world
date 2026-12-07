part of 'pictogram_art.dart';

bool paintLifePictogram(PictogramPen p, String id) {
  switch (id) {
    case 'routineWake':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.42, p.w * 0.64, p.h * 0.32), p.w * 0.08, const Color(0xFF89B8E0));
      p.face(Offset(p.w * 0.5, p.h * 0.34), p.w * 0.12);
    case 'routineBreakfast':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.58), width: p.w * 0.5, height: p.h * 0.22), const Color(0xFFF7F3EE));
      p.circle(Offset(p.w * 0.5, p.h * 0.36), p.w * 0.12, const Color(0xFFF0D56A));
    case 'routineDress':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.22, p.w * 0.44, p.h * 0.5), p.w * 0.1, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.68, p.w * 0.14, p.h * 0.18), p.w * 0.04, const Color(0xFF5D7AA3));
      p.roundRect(Rect.fromLTWH(p.w * 0.54, p.h * 0.68, p.w * 0.14, p.h * 0.18), p.w * 0.04, const Color(0xFF5D7AA3));
    case 'routineTeeth':
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.18, p.w * 0.16, p.h * 0.52), p.w * 0.06, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.62, p.w * 0.32, p.h * 0.16), p.w * 0.06, const Color(0xFFF7F3EE));
    case 'routineBag':
      p.roundRect(Rect.fromLTWH(p.w * 0.26, p.h * 0.32, p.w * 0.48, p.h * 0.46), p.w * 0.1, const Color(0xFFE58B8B));
      p.oval(Rect.fromLTWH(p.w * 0.36, p.h * 0.2, p.w * 0.28, p.h * 0.18), const Color(0xFFE58B8B));
    case 'routineSchool':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.36, p.w * 0.64, p.h * 0.42), p.w * 0.04, const Color(0xFFC7B4F0));
      p.roundRect(Rect.fromLTWH(p.w * 0.4, p.h * 0.18, p.w * 0.2, p.h * 0.2), p.w * 0.02, const Color(0xFFE58B8B));
    case 'routinePlay':
      p.circle(Offset(p.w * 0.38, p.h * 0.5), p.w * 0.16, const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.54, p.h * 0.4, p.w * 0.22, p.h * 0.22), p.w * 0.04, const Color(0xFFF0D56A));
    case 'routineLunch':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.3, p.w * 0.56, p.h * 0.4), p.w * 0.08, const Color(0xFF8FCB9B));
    case 'routineHomework':
      p.roundRect(Rect.fromLTWH(p.w * 0.24, p.h * 0.22, p.w * 0.52, p.h * 0.56), p.w * 0.04, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.34, p.w * 0.36, p.h * 0.06), p.w * 0.02, const Color(0xFF89B8E0));
    case 'routineSnack':
      p.circle(p.c, p.w * 0.22, const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.18, p.w * 0.06, p.h * 0.16), p.w * 0.02, const Color(0xFF8FCB9B));
    case 'routineDinner':
      p.circle(p.c, p.w * 0.28, const Color(0xFFF7F3EE));
      p.circle(p.c, p.w * 0.14, const Color(0xFFF0A56B));
    case 'routineBath':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.58), width: p.w * 0.62, height: p.h * 0.28), const Color(0xFF89B8E0));
      p.circle(Offset(p.w * 0.7, p.h * 0.42), p.w * 0.08, const Color(0xFFF0D56A));
    case 'routinePajamas':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.24, p.w * 0.44, p.h * 0.48), p.w * 0.1, const Color(0xFFC7B4F0));
    case 'routineStory':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.28, p.w * 0.28, p.h * 0.44), p.w * 0.04, const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.5, p.h * 0.28, p.w * 0.28, p.h * 0.44), p.w * 0.04, const Color(0xFF89B8E0));
    case 'routineSleep':
      p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.48, p.w * 0.68, p.h * 0.22), p.w * 0.1, const Color(0xFFC7B4F0));
      p.face(Offset(p.w * 0.38, p.h * 0.4), p.w * 0.1);

    case 'socialHello':
      p.face(Offset(p.w * 0.5, p.h * 0.32), p.w * 0.16);
      p.roundRect(Rect.fromLTWH(p.w * 0.62, p.h * 0.42, p.w * 0.16, p.h * 0.28), p.w * 0.08, const Color(0xFFF3B89A));
    case 'socialBye':
      p.face(Offset(p.w * 0.42, p.h * 0.32), p.w * 0.16);
      p.roundRect(Rect.fromLTWH(p.w * 0.58, p.h * 0.22, p.w * 0.16, p.h * 0.28), p.w * 0.08, const Color(0xFFF3B89A));
    case 'socialPlease':
      p.face(Offset(p.w * 0.5, p.h * 0.28), p.w * 0.14);
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.62), width: p.w * 0.36, height: p.h * 0.16), const Color(0xFFF3B89A));
    case 'socialThanks':
      p.face(Offset(p.w * 0.5, p.h * 0.3), p.w * 0.14);
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.5, p.w * 0.36, p.h * 0.22), p.w * 0.08, const Color(0xFFF0A8C4));
    case 'socialSorry':
      p.face(Offset(p.w * 0.5, p.h * 0.36), p.w * 0.16);
    case 'socialShare':
      p.circle(Offset(p.w * 0.32, p.h * 0.46), p.w * 0.14, const Color(0xFFF3B89A));
      p.circle(Offset(p.w * 0.68, p.h * 0.46), p.w * 0.14, const Color(0xFFF3B89A));
      p.circle(Offset(p.w * 0.5, p.h * 0.62), p.w * 0.1, const Color(0xFFE58B8B));
    case 'socialWait':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.3, p.w * 0.16, p.h * 0.46), p.w * 0.08, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.3, p.w * 0.16, p.h * 0.46), p.w * 0.08, const Color(0xFFC7B4F0));
      p.roundRect(Rect.fromLTWH(p.w * 0.62, p.h * 0.3, p.w * 0.16, p.h * 0.46), p.w * 0.08, const Color(0xFF8FCB9B));
    case 'socialHelp':
      p.plus(p.c, p.w * 0.42, p.w * 0.14, const Color(0xFFE45B6A));
    case 'socialListen':
      p.face(Offset(p.w * 0.46, p.h * 0.4), p.w * 0.16);
      p.oval(Rect.fromLTWH(p.w * 0.62, p.h * 0.34, p.w * 0.16, p.h * 0.22), const Color(0xFFF3B89A));
    case 'socialHighFive':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.34, p.h * 0.5), width: p.w * 0.28, height: p.h * 0.34), const Color(0xFFF3B89A));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.66, p.h * 0.5), width: p.w * 0.28, height: p.h * 0.34), const Color(0xFFF3B89A));
    case 'socialKnock':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.16, p.w * 0.44, p.h * 0.68), p.w * 0.06, const Color(0xFFC4A484));
      p.circle(Offset(p.w * 0.62, p.h * 0.5), p.w * 0.05, const Color(0xFFF0D56A));
    case 'socialTogether':
      p.face(Offset(p.w * 0.34, p.h * 0.36), p.w * 0.12);
      p.face(Offset(p.w * 0.66, p.h * 0.36), p.w * 0.12);
      p.circle(Offset(p.w * 0.5, p.h * 0.66), p.w * 0.1, const Color(0xFFF0D56A));
    case 'socialInvite':
      p.face(Offset(p.w * 0.4, p.h * 0.32), p.w * 0.14);
      p.roundRect(Rect.fromLTWH(p.w * 0.58, p.h * 0.42, p.w * 0.2, p.h * 0.12), p.w * 0.06, const Color(0xFFF3B89A));
    case 'socialQuiet':
      p.face(Offset(p.w * 0.5, p.h * 0.4), p.w * 0.18);
      p.circle(Offset(p.w * 0.5, p.h * 0.52), p.w * 0.04, const Color(0xFFF0A8C4));
    case 'socialSit':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.52, p.w * 0.64, p.h * 0.16), p.w * 0.06, const Color(0xFFC4A484));
      p.face(Offset(p.w * 0.36, p.h * 0.36), p.w * 0.1);
      p.face(Offset(p.w * 0.64, p.h * 0.36), p.w * 0.1);

    case 'timeMorning':
      p.circle(Offset(p.w * 0.5, p.h * 0.46), p.w * 0.22, const Color(0xFFF0D56A));
    case 'timeNoon':
      p.circle(p.c, p.w * 0.26, const Color(0xFFF6E7A8));
      p.circle(p.c, p.w * 0.16, const Color(0xFFF0D56A));
    case 'timeAfternoon':
      p.circle(Offset(p.w * 0.62, p.h * 0.4), p.w * 0.18, const Color(0xFFF0A56B));
    case 'timeEvening':
      p.circle(Offset(p.w * 0.38, p.h * 0.52), p.w * 0.2, const Color(0xFFF0A56B));
    case 'timeNight':
      p.circle(Offset(p.w * 0.46, p.h * 0.46), p.w * 0.2, const Color(0xFFC7B4F0));
      p.circle(Offset(p.w * 0.54, p.h * 0.4), p.w * 0.14, const Color(0xFF5D7AA3));
    case 'timeClock':
      p.circle(p.c, p.w * 0.28, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.48, p.h * 0.3, p.w * 0.05, p.h * 0.22), p.w * 0.02, const Color(0xFF5C5560));
    case 'timeWatch':
      p.circle(p.c, p.w * 0.2, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.44, p.w * 0.14, p.h * 0.12), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.64, p.h * 0.44, p.w * 0.14, p.h * 0.12), p.w * 0.04, const Color(0xFFC4A484));
    case 'timeCalendar':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.22, p.w * 0.56, p.h * 0.56), p.w * 0.06, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.22, p.w * 0.56, p.h * 0.14), p.w * 0.06, const Color(0xFFE58B8B));
    case 'timeHourglass':
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.18, p.w * 0.32, p.h * 0.12), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.7, p.w * 0.32, p.h * 0.12), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.3, p.w * 0.16, p.h * 0.4), p.w * 0.08, const Color(0xFFF0D56A));
    case 'timeAlarm':
      p.circle(Offset(p.w * 0.5, p.h * 0.54), p.w * 0.22, const Color(0xFFE58B8B));
      p.circle(Offset(p.w * 0.32, p.h * 0.32), p.w * 0.08, const Color(0xFFF0D56A));
      p.circle(Offset(p.w * 0.68, p.h * 0.32), p.w * 0.08, const Color(0xFFF0D56A));
    case 'timeTimer':
      p.circle(p.c, p.w * 0.24, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.44, p.h * 0.18, p.w * 0.12, p.h * 0.1), p.w * 0.04, const Color(0xFF5C5560));
    case 'timeToday':
      p.roundRect(Rect.fromLTWH(p.w * 0.24, p.h * 0.24, p.w * 0.52, p.h * 0.52), p.w * 0.08, const Color(0xFF89B8E0));
      p.circle(p.c, p.w * 0.1, const Color(0xFFF0D56A));
    case 'timeTomorrow':
      p.roundRect(Rect.fromLTWH(p.w * 0.24, p.h * 0.24, p.w * 0.52, p.h * 0.52), p.w * 0.08, const Color(0xFFC7B4F0));
    case 'timeBedtime':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.5, p.w * 0.64, p.h * 0.22), p.w * 0.08, const Color(0xFFC7B4F0));
      p.circle(Offset(p.w * 0.7, p.h * 0.28), p.w * 0.1, const Color(0xFFF6E7A8));
    case 'timeWait':
      p.circle(p.c, p.w * 0.24, const Color(0xFFB7B2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.48, p.h * 0.32, p.w * 0.05, p.h * 0.2), p.w * 0.02, const Color(0xFF5C5560));

    case 'trafficRedLight':
      p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.16, p.w * 0.24, p.h * 0.68), p.w * 0.08, const Color(0xFF5C5560));
      p.circle(Offset(p.w * 0.5, p.h * 0.3), p.w * 0.08, const Color(0xFFE45B6A));
      p.circle(Offset(p.w * 0.5, p.h * 0.5), p.w * 0.07, const Color(0xFF7A6B76));
      p.circle(Offset(p.w * 0.5, p.h * 0.7), p.w * 0.07, const Color(0xFF7A6B76));
    case 'trafficYellowLight':
      p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.16, p.w * 0.24, p.h * 0.68), p.w * 0.08, const Color(0xFF5C5560));
      p.circle(Offset(p.w * 0.5, p.h * 0.3), p.w * 0.07, const Color(0xFF7A6B76));
      p.circle(Offset(p.w * 0.5, p.h * 0.5), p.w * 0.08, const Color(0xFFF0D56A));
      p.circle(Offset(p.w * 0.5, p.h * 0.7), p.w * 0.07, const Color(0xFF7A6B76));
    case 'trafficGreenLight':
      p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.16, p.w * 0.24, p.h * 0.68), p.w * 0.08, const Color(0xFF5C5560));
      p.circle(Offset(p.w * 0.5, p.h * 0.3), p.w * 0.07, const Color(0xFF7A6B76));
      p.circle(Offset(p.w * 0.5, p.h * 0.5), p.w * 0.07, const Color(0xFF7A6B76));
      p.circle(Offset(p.w * 0.5, p.h * 0.7), p.w * 0.08, const Color(0xFF8FCB9B));
    case 'trafficStop':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.56, height: p.h * 0.56), p.w * 0.12, const Color(0xFFE45B6A));
    case 'trafficCrosswalk':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.22, p.w * 0.14, p.h * 0.56), p.w * 0.02, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.22, p.w * 0.14, p.h * 0.56), p.w * 0.02, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.66, p.h * 0.22, p.w * 0.14, p.h * 0.56), p.w * 0.02, const Color(0xFFF7F3EE));
    case 'trafficWalk':
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.18, p.w * 0.32, p.h * 0.64), p.w * 0.08, const Color(0xFF5C5560));
      p.circle(Offset(p.w * 0.5, p.h * 0.38), p.w * 0.06, const Color(0xFF8FCB9B));
      p.roundRect(Rect.fromLTWH(p.w * 0.44, p.h * 0.46, p.w * 0.12, p.h * 0.24), p.w * 0.04, const Color(0xFF8FCB9B));
    case 'trafficDontWalk':
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.18, p.w * 0.32, p.h * 0.64), p.w * 0.08, const Color(0xFF5C5560));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.46), width: p.w * 0.16, height: p.h * 0.22), const Color(0xFFE45B6A));
    case 'trafficSeatbelt':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.18, p.w * 0.16, p.h * 0.64), p.w * 0.06, const Color(0xFF5D7AA3));
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.42, p.w * 0.28, p.h * 0.16), p.w * 0.06, const Color(0xFFB7B2B8));
    case 'trafficHelmet':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.46), width: p.w * 0.5, height: p.h * 0.36), const Color(0xFFE58B8B));
    case 'trafficCarSeat':
      p.roundRect(Rect.fromLTWH(p.w * 0.26, p.h * 0.22, p.w * 0.48, p.h * 0.56), p.w * 0.12, const Color(0xFF89B8E0));
    case 'trafficCone':
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.18, p.w * 0.16, p.h * 0.54), p.w * 0.04, const Color(0xFFF0A56B));
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.68, p.w * 0.4, p.h * 0.12), p.w * 0.04, const Color(0xFFF0A56B));
    case 'trafficYield':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.56, height: p.h * 0.5), p.w * 0.08, const Color(0xFFF0D56A));
    case 'trafficSidewalk':
      p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.4, p.w * 0.68, p.h * 0.22), p.w * 0.04, const Color(0xFFB7B2B8));
    case 'trafficSchoolSign':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.52, height: p.h * 0.52), p.w * 0.08, const Color(0xFFF0D56A));
      p.face(Offset(p.w * 0.5, p.h * 0.46), p.w * 0.1);
    case 'trafficZebra':
      p.roundRect(Rect.fromLTWH(p.w * 0.2, p.h * 0.28, p.w * 0.12, p.h * 0.44), p.w * 0.02, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.44, p.h * 0.28, p.w * 0.12, p.h * 0.44), p.w * 0.02, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.68, p.h * 0.28, p.w * 0.12, p.h * 0.44), p.w * 0.02, const Color(0xFFF7F3EE));

    case 'cleanBroom':
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.12, p.w * 0.08, p.h * 0.5), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.58, p.w * 0.44, p.h * 0.22), p.w * 0.06, const Color(0xFFF0D56A));
    case 'cleanMop':
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.12, p.w * 0.08, p.h * 0.46), p.w * 0.04, const Color(0xFFC4A484));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.7), width: p.w * 0.42, height: p.h * 0.18), const Color(0xFF89B8E0));
    case 'cleanDustpan':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.46, p.w * 0.56, p.h * 0.22), p.w * 0.04, const Color(0xFFB7B2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.62, p.h * 0.22, p.w * 0.1, p.h * 0.28), p.w * 0.04, const Color(0xFFB7B2B8));
    case 'cleanCloth':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.52, height: p.h * 0.4), p.w * 0.1, const Color(0xFF8FCB9B));
    case 'cleanBucket':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.36, p.w * 0.44, p.h * 0.4), p.w * 0.08, const Color(0xFF89B8E0));
      p.oval(Rect.fromLTWH(p.w * 0.28, p.h * 0.28, p.w * 0.44, p.h * 0.16), const Color(0xFF89B8E0));
    case 'cleanTrash':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.32, p.w * 0.44, p.h * 0.48), p.w * 0.1, const Color(0xFF8FCB9B));
      p.roundRect(Rect.fromLTWH(p.w * 0.36, p.h * 0.22, p.w * 0.28, p.h * 0.12), p.w * 0.04, const Color(0xFF5C5560));
    case 'cleanSpray':
      p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.36, p.w * 0.24, p.h * 0.42), p.w * 0.08, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.44, p.h * 0.18, p.w * 0.12, p.h * 0.2), p.w * 0.04, const Color(0xFFB7B2B8));
    case 'cleanGloves':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.38, p.h * 0.5), width: p.w * 0.28, height: p.h * 0.4), const Color(0xFFF0D56A));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.62, p.h * 0.5), width: p.w * 0.28, height: p.h * 0.4), const Color(0xFFF0D56A));
    case 'cleanDuster':
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.36, p.w * 0.08, p.h * 0.4), p.w * 0.04, const Color(0xFFC4A484));
      p.circle(Offset(p.w * 0.5, p.h * 0.3), p.w * 0.16, const Color(0xFFF0A8C4));
    case 'cleanRecycling':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.28, p.w * 0.44, p.h * 0.48), p.w * 0.1, const Color(0xFF8FCB9B));
      p.circle(p.c, p.w * 0.1, const Color(0xFFF7F3EE));
    case 'cleanTrashBag':
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.28, p.w * 0.4, p.h * 0.5), p.w * 0.12, const Color(0xFFB7B2B8));
    case 'cleanBrush':
      p.roundRect(Rect.fromLTWH(p.w * 0.44, p.h * 0.16, p.w * 0.12, p.h * 0.4), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.52, p.w * 0.4, p.h * 0.24), p.w * 0.06, const Color(0xFF89B8E0));
    case 'cleanSqueegee':
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.16, p.w * 0.08, p.h * 0.46), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.24, p.h * 0.58, p.w * 0.52, p.h * 0.12), p.w * 0.04, const Color(0xFF5C5560));
    case 'cleanSoapBottle':
      p.roundRect(Rect.fromLTWH(p.w * 0.36, p.h * 0.28, p.w * 0.28, p.h * 0.5), p.w * 0.1, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.16, p.w * 0.16, p.h * 0.14), p.w * 0.04, const Color(0xFF8FCB9B));
    case 'cleanToiletBrush':
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.12, p.w * 0.08, p.h * 0.46), p.w * 0.04, const Color(0xFFB7B2B8));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.68), width: p.w * 0.28, height: p.h * 0.22), const Color(0xFF89B8E0));

    case 'dayBell':
      p.circle(Offset(p.w * 0.5, p.h * 0.46), p.w * 0.22, const Color(0xFFF0D56A));
      p.roundRect(Rect.fromLTWH(p.w * 0.48, p.h * 0.66, p.w * 0.04, p.h * 0.12), p.w * 0.02, const Color(0xFF5C5560));
    case 'dayLineUp':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.36, p.w * 0.16, p.h * 0.36), p.w * 0.08, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.36, p.w * 0.16, p.h * 0.36), p.w * 0.08, const Color(0xFFC7B4F0));
      p.roundRect(Rect.fromLTWH(p.w * 0.66, p.h * 0.36, p.w * 0.16, p.h * 0.36), p.w * 0.08, const Color(0xFF8FCB9B));
    case 'dayRecess':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.28, p.w * 0.18, p.h * 0.46), p.w * 0.04, const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.4, p.h * 0.2, p.w * 0.4, p.h * 0.12), p.w * 0.04, const Color(0xFFE58B8B));
    case 'dayRaisingHand':
      p.face(Offset(p.w * 0.42, p.h * 0.36), p.w * 0.14);
      p.roundRect(Rect.fromLTWH(p.w * 0.58, p.h * 0.16, p.w * 0.14, p.h * 0.32), p.w * 0.06, const Color(0xFFF3B89A));
    case 'dayLunchbox':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.32, p.w * 0.56, p.h * 0.4), p.w * 0.1, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.26, p.w * 0.16, p.h * 0.1), p.w * 0.04, const Color(0xFFF0D56A));
    case 'dayHomework':
      p.roundRect(Rect.fromLTWH(p.w * 0.24, p.h * 0.2, p.w * 0.52, p.h * 0.6), p.w * 0.04, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.32, p.w * 0.36, p.h * 0.05), p.w * 0.02, const Color(0xFF5D7AA3));
    case 'dayWaterBottle':
      p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.28, p.w * 0.24, p.h * 0.5), p.w * 0.1, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.16, p.w * 0.16, p.h * 0.14), p.w * 0.04, const Color(0xFFB7B2B8));
    case 'dayCubbie':
      p.roundRect(Rect.fromLTWH(p.w * 0.2, p.h * 0.22, p.w * 0.6, p.h * 0.56), p.w * 0.06, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.32, p.w * 0.2, p.h * 0.36), p.w * 0.04, const Color(0xFFF7F3EE));
    case 'dayCircleTime':
      p.circle(p.c, p.w * 0.28, const Color(0xFFF0A8C4));
      p.face(Offset(p.w * 0.5, p.h * 0.28), p.w * 0.08);
      p.face(Offset(p.w * 0.28, p.h * 0.52), p.w * 0.08);
      p.face(Offset(p.w * 0.72, p.h * 0.52), p.w * 0.08);
    case 'dayFlag':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.16, p.w * 0.08, p.h * 0.68), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.36, p.h * 0.18, p.w * 0.4, p.h * 0.28), p.w * 0.04, const Color(0xFFE45B6A));
    case 'dayStar':
      p.circle(p.c, p.w * 0.22, const Color(0xFFF0D56A));
    case 'dayNameTag':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.56, height: p.h * 0.32), p.w * 0.08, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.46, p.w * 0.36, p.h * 0.06), p.w * 0.02, const Color(0xFF89B8E0));
    case 'dayBus':
      p.roundRect(Rect.fromLTWH(p.w * 0.14, p.h * 0.34, p.w * 0.72, p.h * 0.32), p.w * 0.1, const Color(0xFFF0D56A));
      p.circle(Offset(p.w * 0.3, p.h * 0.7), p.w * 0.08, const Color(0xFF5C5560));
      p.circle(Offset(p.w * 0.7, p.h * 0.7), p.w * 0.08, const Color(0xFF5C5560));
    case 'dayHomeTime':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.36, p.w * 0.56, p.h * 0.4), p.w * 0.06, const Color(0xFFF0A8C4));
      p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.18, p.w * 0.24, p.h * 0.2), p.w * 0.04, const Color(0xFFE58B8B));
    case 'dayShowTell':
      p.face(Offset(p.w * 0.42, p.h * 0.32), p.w * 0.14);
      p.circle(Offset(p.w * 0.66, p.h * 0.54), p.w * 0.12, const Color(0xFFE58B8B));
    default:
      return false;
  }
  return true;
}
