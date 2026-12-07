part of 'pictogram_art.dart';

bool paintWorldPictogram(PictogramPen p, String id) {
  switch (id) {
    case 'bugLadybug':
      _bug(p, body: const Color(0xFFE45B6A), head: const Color(0xFF5C5560), spots: 4);
    case 'bugBee':
      _bug(p, body: const Color(0xFFF0D56A), head: const Color(0xFF5C5560), stripes: true, wings: true);
    case 'bugAnt':
      _bug(p, body: const Color(0xFF5C5560), head: const Color(0xFF5C5560), tiny: true, extra: true);
    case 'bugSnail':
      _snail(p, const Color(0xFFF3B89A), const Color(0xFF8FCB9B));
    case 'bugGrasshopper':
      _bug(p, body: const Color(0xFF8FCB9B), head: const Color(0xFF6FA87A), longLegs: true);
    case 'bugFirefly':
      _bug(p, body: const Color(0xFF5C5560), head: const Color(0xFF5C5560), glow: const Color(0xFFE6C25A));
    case 'bugDragonfly':
      _bug(p, body: const Color(0xFF7DC8C2), head: const Color(0xFF5D7AA3), wings: true, long: true);
    case 'bugCaterpillar':
      _caterpillar(p, const Color(0xFF8FCB9B));
    case 'bugBeetle':
      _bug(p, body: const Color(0xFF5D7AA3), head: const Color(0xFF5C5560), spots: 2);
    case 'bugSpider':
      _spider(p);
    case 'bugWorm':
      _worm(p, const Color(0xFFF0A8C4));
    case 'bugMosquito':
      _bug(p, body: const Color(0xFF7A6B76), head: const Color(0xFF5C5560), tiny: true, wings: true);
    case 'bugCricket':
      _bug(p, body: const Color(0xFF86D0B0), head: const Color(0xFF6FA87A), longLegs: true);
    case 'bugMoth':
      _bug(p, body: const Color(0xFFC4A484), head: const Color(0xFF5C5560), wings: true);
    case 'bugLadyfly':
      _bug(p, body: const Color(0xFF5C5560), head: const Color(0xFF5C5560), wings: true);

    case 'seaWhale':
      _seaFish(p, const Color(0xFF89B8E0), fat: true, spout: true);
    case 'seaDolphin':
      _seaFish(p, const Color(0xFF7DC8C2), smile: true);
    case 'seaShark':
      _seaFish(p, const Color(0xFF5D7AA3), fin: true);
    case 'seaOctopus':
      _octopus(p, const Color(0xFFB79AD4));
    case 'seaStarfish':
      _starFish(p, const Color(0xFFF0A56B));
    case 'seaCrab':
      _crab(p, const Color(0xFFE58B8B));
    case 'seaSeahorse':
      _seahorse(p, const Color(0xFFF0A56B));
    case 'seaJellyfish':
      _jelly(p, const Color(0xFFF0A8C4));
    case 'seaClownfish':
      _seaFish(p, const Color(0xFFF0A56B), stripes: true);
    case 'seaSeal':
      _seal(p, const Color(0xFFB7B2B8));
    case 'seaRay':
      _ray(p, const Color(0xFF5D7AA3));
    case 'seaLobster':
      _crab(p, const Color(0xFFE45B6A), lobster: true);
    case 'seaCoral':
      _coral(p);
    case 'seaShell':
      _shell(p, const Color(0xFFF3B89A));
    case 'seaPenguin':
      _penguin(p);

    case 'flowerRose':
      _flower(p, const Color(0xFFE45B6A), petals: 8, full: true);
    case 'flowerDaisy':
      _flower(p, const Color(0xFFF7F3EE), center: const Color(0xFFF0D56A), petals: 10);
    case 'flowerTulip':
      _tulip(p, const Color(0xFFF0A8C4));
    case 'flowerSunflower':
      _flower(p, const Color(0xFFF0D56A), center: const Color(0xFFC4A484), petals: 12, big: true);
    case 'flowerLily':
      _flower(p, const Color(0xFFF7F3EE), petals: 6, tall: true);
    case 'flowerLavender':
      _lavender(p);
    case 'flowerOrchid':
      _flower(p, const Color(0xFFB79AD4), petals: 5, fancy: true);
    case 'flowerDandelion':
      _dandelion(p);
    case 'flowerPoppy':
      _flower(p, const Color(0xFFE58B8B), petals: 4, thin: true);
    case 'flowerCarnation':
      _flower(p, const Color(0xFFF0A8C4), petals: 12, ruffle: true);
    case 'flowerLotus':
      _lotus(p);
    case 'flowerBlossom':
      _flower(p, const Color(0xFFF0A8C4), petals: 5, small: true);
    case 'flowerHibiscus':
      _flower(p, const Color(0xFFE45B6A), petals: 5, big: true);
    case 'flowerViolet':
      _flower(p, const Color(0xFFB79AD4), petals: 5, small: true);
    case 'flowerBluebell':
      _bluebell(p);

    case 'musicPiano':
      _piano(p);
    case 'musicGuitar':
      _guitar(p, const Color(0xFFC4A484));
    case 'musicViolin':
      _guitar(p, const Color(0xFFC4A484), slim: true);
    case 'musicFlute':
      _flute(p, const Color(0xFF89B8E0));
    case 'musicDrum':
      _drumKit(p);
    case 'musicTrumpet':
      _trumpet(p);
    case 'musicHarp':
      _harp(p);
    case 'musicSaxophone':
      _sax(p);
    case 'musicTriangle':
      _triInst(p);
    case 'musicTambourine':
      _tambourine(p);
    case 'musicAccordion':
      _accordion(p);
    case 'musicUkulele':
      _guitar(p, const Color(0xFFF0D56A), small: true);
    case 'musicBell':
      _bell(p, const Color(0xFFE6C25A));
    case 'musicRecorder':
      _flute(p, const Color(0xFFF3B89A));
    case 'musicMaracas':
      _maracas(p);

    case 'spaceSun':
      p.circle(p.c, p.w * 0.28, const Color(0xFFF0D56A));
    case 'spaceMoon':
      p.circle(p.c, p.w * 0.26, const Color(0xFFF6E7A8));
      p.circle(Offset(p.w * 0.6, p.h * 0.42), p.w * 0.18, const Color(0xFFC7B4F0));
    case 'spaceStar':
      _worldStar(p, p.c, p.w * 0.32, const Color(0xFFE6C25A));
    case 'spaceEarth':
      p.circle(p.c, p.w * 0.28, const Color(0xFF89B8E0));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.42, p.h * 0.48), width: p.w * 0.22, height: p.h * 0.14), const Color(0xFF8FCB9B));
    case 'spaceMars':
      p.circle(p.c, p.w * 0.26, const Color(0xFFE58B8B));
    case 'spaceSaturn':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.7, height: p.h * 0.16), const Color(0xFFF3B89A));
      p.circle(p.c, p.w * 0.2, const Color(0xFFE6C25A));
    case 'spaceRocket':
      _rocket(p);
    case 'spaceComet':
      p.oval(Rect.fromLTWH(p.w * 0.18, p.h * 0.42, p.w * 0.38, p.h * 0.12), const Color(0xFFC7B4F0));
      p.circle(Offset(p.w * 0.66, p.h * 0.48), p.w * 0.12, const Color(0xFFF7F3EE));
    case 'spaceAlien':
      _alien(p);
    case 'spaceSatellite':
      _satellite(p);
    case 'spaceTelescope':
      _telescope(p);
    case 'spaceGalaxy':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.62, height: p.h * 0.28), const Color(0xFFB79AD4));
      p.circle(p.c, p.w * 0.08, const Color(0xFFF0D56A));
    case 'spaceUfo':
      _ufo(p);
    case 'spaceMeteor':
      p.circle(Offset(p.w * 0.62, p.h * 0.36), p.w * 0.12, const Color(0xFFC4A484));
      p.oval(Rect.fromLTWH(p.w * 0.2, p.h * 0.42, p.w * 0.36, p.h * 0.1), const Color(0xFFF0A56B));
    case 'spacePlanet':
      p.circle(p.c, p.w * 0.28, const Color(0xFF7DC8C2));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.42), width: p.w * 0.4, height: p.h * 0.08), const Color(0xFF5D7AA3));

    case 'dinoTrex':
      _dino(p, const Color(0xFF8FCB9B), shortArms: true);
    case 'dinoTriceratops':
      _dino(p, const Color(0xFF86D0B0), horns: 3);
    case 'dinoStegosaurus':
      _dino(p, const Color(0xFF8FCB9B), plates: true);
    case 'dinoBrachiosaurus':
      _dino(p, const Color(0xFF7DC8C2), longNeck: true);
    case 'dinoPterodactyl':
      _dino(p, const Color(0xFFB79AD4), wings: true);
    case 'dinoVelociraptor':
      _dino(p, const Color(0xFFE58B8B), slim: true);
    case 'dinoSpinosaurus':
      _dino(p, const Color(0xFF5D7AA3), sail: true);
    case 'dinoAnkylosaurus':
      _dino(p, const Color(0xFFC4A484), armor: true);
    case 'dinoParasaurolophus':
      _dino(p, const Color(0xFF89B8E0), crest: true);
    case 'dinoEgg':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.42, height: p.h * 0.54), const Color(0xFFF7F3EE));
      p.circle(Offset(p.w * 0.42, p.h * 0.42), p.w * 0.05, const Color(0xFF8FCB9B));
    case 'dinoFossil':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.7, height: p.h * 0.5), p.w * 0.1, const Color(0xFFC4A484));
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.42, height: p.h * 0.12), p.w * 0.04, const Color(0xFFF7F3EE));
    case 'dinoVolcano':
      _volcano(p);
    case 'dinoPalm':
      _palm(p);
    case 'dinoNest':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.62), width: p.w * 0.62, height: p.h * 0.28), const Color(0xFFC4A484));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.42, p.h * 0.5), width: p.w * 0.18, height: p.h * 0.22), const Color(0xFFF7F3EE));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.58, p.h * 0.5), width: p.w * 0.18, height: p.h * 0.22), const Color(0xFFF7F3EE));
    case 'dinoFootprint':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.58), width: p.w * 0.32, height: p.h * 0.4), const Color(0xFFC4A484));
      p.circle(Offset(p.w * 0.32, p.h * 0.32), p.w * 0.08, const Color(0xFFC4A484));
      p.circle(Offset(p.w * 0.5, p.h * 0.26), p.w * 0.08, const Color(0xFFC4A484));
      p.circle(Offset(p.w * 0.68, p.h * 0.32), p.w * 0.08, const Color(0xFFC4A484));

    case 'sportSoccer':
      p.circle(p.c, p.w * 0.28, const Color(0xFFF7F3EE));
      p.circle(p.c, p.w * 0.1, const Color(0xFF5C5560));
    case 'sportBasketball':
      p.circle(p.c, p.w * 0.28, const Color(0xFFF0A56B));
    case 'sportTennis':
      p.circle(p.c, p.w * 0.26, const Color(0xFFD9E86A));
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.46, p.w * 0.64, p.h * 0.06), p.w * 0.03, const Color(0xFFF7F3EE));
    case 'sportSwimming':
      p.oval(Rect.fromLTWH(p.w * 0.12, p.h * 0.58, p.w * 0.76, p.h * 0.16), const Color(0xFF89B8E0));
      p.face(Offset(p.w * 0.5, p.h * 0.42), p.w * 0.12);
    case 'sportRunning':
      p.face(Offset(p.w * 0.42, p.h * 0.28), p.w * 0.1);
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.38, p.w * 0.22, p.h * 0.28), p.w * 0.06, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.52, p.h * 0.62, p.w * 0.22, p.h * 0.08), p.w * 0.04, const Color(0xFF5C5560));
    case 'sportCycling':
      p.circle(Offset(p.w * 0.3, p.h * 0.68), p.w * 0.12, const Color(0xFF5C5560));
      p.circle(Offset(p.w * 0.7, p.h * 0.68), p.w * 0.12, const Color(0xFF5C5560));
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.4, p.w * 0.36, p.h * 0.08), p.w * 0.03, const Color(0xFFE58B8B));
    case 'sportBaseball':
      p.circle(p.c, p.w * 0.26, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.3, p.w * 0.08, p.h * 0.4), p.w * 0.03, const Color(0xFFE58B8B));
    case 'sportVolleyball':
      p.circle(p.c, p.w * 0.28, const Color(0xFFF0D56A));
    case 'sportSkating':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.38, p.w * 0.44, p.h * 0.16), p.w * 0.08, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.58, p.w * 0.56, p.h * 0.08), p.w * 0.02, const Color(0xFF5C5560));
    case 'sportSkiing':
      p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.7, p.w * 0.68, p.h * 0.08), p.w * 0.04, const Color(0xFF89B8E0));
      p.face(Offset(p.w * 0.5, p.h * 0.28), p.w * 0.1);
    case 'sportYoga':
      p.face(Offset(p.w * 0.5, p.h * 0.28), p.w * 0.1);
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.62), width: p.w * 0.5, height: p.h * 0.22), const Color(0xFF8FCB9B));
    case 'sportPingPong':
      p.circle(Offset(p.w * 0.62, p.h * 0.38), p.w * 0.08, const Color(0xFFF0D56A));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.38, p.h * 0.58), width: p.w * 0.36, height: p.h * 0.22), const Color(0xFFE58B8B));
    case 'sportGolf':
      p.circle(Offset(p.w * 0.38, p.h * 0.68), p.w * 0.07, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.52, p.h * 0.22, p.w * 0.08, p.h * 0.52), p.w * 0.03, const Color(0xFFC4A484));
    case 'sportHockey':
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.18, p.w * 0.1, p.h * 0.5), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.62, p.w * 0.36, p.h * 0.12), p.w * 0.04, const Color(0xFF5C5560));
    case 'sportJumping':
      p.face(Offset(p.w * 0.5, p.h * 0.24), p.w * 0.1);
      p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.34, p.w * 0.24, p.h * 0.22), p.w * 0.06, const Color(0xFFF0A8C4));
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.58, p.w * 0.16, p.h * 0.16), p.w * 0.05, const Color(0xFF89B8E0));

    case 'schoolBag':
      p.roundRect(Rect.fromLTWH(p.w * 0.24, p.h * 0.3, p.w * 0.52, p.h * 0.5), p.w * 0.1, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.18, p.w * 0.4, p.h * 0.12), p.w * 0.06, const Color(0xFF5D7AA3));
    case 'schoolPencil':
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.12, p.w * 0.16, p.h * 0.64), p.w * 0.04, const Color(0xFFF0D56A));
      p.blob(_tri(p, Offset(p.w * 0.5, p.h * 0.86), p.w * 0.16, p.h * 0.14), const Color(0xFFF3B89A));
    case 'schoolNotebook':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.18, p.w * 0.56, p.h * 0.64), p.w * 0.06, const Color(0xFF8FCB9B));
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.28, p.w * 0.4, p.h * 0.06), p.w * 0.02, const Color(0xFFF7F3EE));
    case 'schoolEraser':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.5, height: p.h * 0.28), p.w * 0.08, const Color(0xFFF0A8C4));
    case 'schoolScissors':
      p.circle(Offset(p.w * 0.36, p.h * 0.62), p.w * 0.1, const Color(0xFF89B8E0));
      p.circle(Offset(p.w * 0.64, p.h * 0.62), p.w * 0.1, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.18, p.w * 0.08, p.h * 0.42), p.w * 0.03, const Color(0xFFB7B2B8));
    case 'schoolRuler':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.78, height: p.h * 0.18), p.w * 0.04, const Color(0xFFF0D56A));
    case 'schoolCrayon':
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.16, p.w * 0.16, p.h * 0.56), p.w * 0.05, const Color(0xFFE58B8B));
      p.blob(_tri(p, Offset(p.w * 0.5, p.h * 0.82), p.w * 0.16, p.h * 0.12), const Color(0xFFE45B6A));
    case 'schoolGlue':
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.34, p.w * 0.32, p.h * 0.42), p.w * 0.08, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.4, p.h * 0.18, p.w * 0.2, p.h * 0.18), p.w * 0.04, const Color(0xFFE58B8B));
    case 'schoolSharpener':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.42, height: p.h * 0.32), p.w * 0.08, const Color(0xFF89B8E0));
      p.circle(p.c, p.w * 0.06, const Color(0xFF5C5560));
    case 'schoolDesk':
      p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.4, p.w * 0.68, p.h * 0.12), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.52, p.w * 0.1, p.h * 0.28), p.w * 0.03, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.68, p.h * 0.52, p.w * 0.1, p.h * 0.28), p.w * 0.03, const Color(0xFFC4A484));
    case 'schoolBoard':
      p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.22, p.w * 0.68, p.h * 0.5), p.w * 0.06, const Color(0xFF8FCB9B));
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.72, p.w * 0.16, p.h * 0.1), p.w * 0.03, const Color(0xFFC4A484));
    case 'schoolBook':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.22, p.w * 0.56, p.h * 0.56), p.w * 0.06, const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.22, p.w * 0.08, p.h * 0.56), p.w * 0.02, const Color(0xFFF0D56A));
    case 'schoolPaint':
      p.circle(Offset(p.w * 0.5, p.h * 0.58), p.w * 0.22, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.18, p.w * 0.08, p.h * 0.32), p.w * 0.03, const Color(0xFFC4A484));
    case 'schoolCalculator':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.16, p.w * 0.44, p.h * 0.68), p.w * 0.08, const Color(0xFF5C5560));
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.22, p.w * 0.32, p.h * 0.16), p.w * 0.04, const Color(0xFF8FCB9B));
    case 'schoolGlobe':
      p.circle(Offset(p.w * 0.5, p.h * 0.44), p.w * 0.26, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.7, p.w * 0.32, p.h * 0.1), p.w * 0.04, const Color(0xFFC4A484));

    case 'seasonSpring':
      _flower(p, const Color(0xFFF0A8C4), petals: 6, small: true);
    case 'seasonSummer':
      p.circle(p.c, p.w * 0.26, const Color(0xFFF0D56A));
    case 'seasonAutumn':
      _leaf(p, const Color(0xFFF0A56B));
    case 'seasonWinter':
      _worldStar(p, p.c, p.w * 0.3, const Color(0xFFBFDFF0));
    case 'seasonLeaf':
      _leaf(p, const Color(0xFF8FCB9B));
    case 'seasonSnowflake':
      _worldStar(p, p.c, p.w * 0.28, const Color(0xFF89B8E0));
    case 'seasonPicnic':
      p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.58, p.w * 0.68, p.h * 0.18), p.w * 0.04, const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.36, p.w * 0.32, p.h * 0.22), p.w * 0.06, const Color(0xFFF0D56A));
    case 'seasonBoot':
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.22, p.w * 0.24, p.h * 0.42), p.w * 0.08, const Color(0xFFF0D56A));
      p.oval(Rect.fromLTWH(p.w * 0.34, p.h * 0.58, p.w * 0.4, p.h * 0.2), const Color(0xFFF0D56A));
    case 'seasonMittem':
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.28, p.w * 0.32, p.h * 0.44), p.w * 0.14, const Color(0xFFE58B8B));
    case 'seasonKite':
      p.blob(_tri(p, Offset(p.w * 0.5, p.h * 0.22), p.w * 0.42, p.h * 0.42), const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.48, p.h * 0.58, p.w * 0.04, p.h * 0.24), p.w * 0.02, const Color(0xFF5C5560));
    case 'seasonIcicle':
      p.blob(_tri(p, Offset(p.w * 0.5, p.h * 0.78), p.w * 0.22, p.h * 0.52), const Color(0xFFBFDFF0));
    case 'seasonBlossomTree':
      p.roundRect(Rect.fromLTWH(p.w * 0.44, p.h * 0.48, p.w * 0.12, p.h * 0.34), p.w * 0.04, const Color(0xFFC4A484));
      p.circle(Offset(p.w * 0.5, p.h * 0.36), p.w * 0.24, const Color(0xFFF0A8C4));
    case 'seasonHarvest':
      p.circle(Offset(p.w * 0.38, p.h * 0.52), p.w * 0.16, const Color(0xFFF0A56B));
      p.circle(Offset(p.w * 0.6, p.h * 0.52), p.w * 0.16, const Color(0xFFE58B8B));
    case 'seasonPuddle':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.62), width: p.w * 0.62, height: p.h * 0.18), const Color(0xFF89B8E0));
    case 'seasonSunhat':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.58), width: p.w * 0.7, height: p.h * 0.16), const Color(0xFFF0D56A));
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.28, p.w * 0.36, p.h * 0.26), p.w * 0.12, const Color(0xFFF6E7A8));

    case 'sweetCake':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.42, p.w * 0.56, p.h * 0.32), p.w * 0.08, const Color(0xFFF3B89A));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.32, p.w * 0.56, p.h * 0.14), p.w * 0.08, const Color(0xFFF0A8C4));
    case 'sweetIceCream':
      p.blob(_tri(p, Offset(p.w * 0.5, p.h * 0.86), p.w * 0.28, p.h * 0.36), const Color(0xFFF3B89A));
      p.circle(Offset(p.w * 0.5, p.h * 0.38), p.w * 0.18, const Color(0xFFF0A8C4));
    case 'sweetChocolate':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.5, height: p.h * 0.36), p.w * 0.06, const Color(0xFFC4A484));
    case 'sweetCookie':
      p.circle(p.c, p.w * 0.26, const Color(0xFFE6C25A));
      p.circle(Offset(p.w * 0.42, p.h * 0.44), p.w * 0.04, const Color(0xFFC4A484));
    case 'sweetWaffle':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.56, height: p.h * 0.4), p.w * 0.08, const Color(0xFFE6C25A));
    case 'sweetDonut':
      p.circle(p.c, p.w * 0.28, const Color(0xFFF0A8C4));
      p.circle(p.c, p.w * 0.1, const Color(0xFFF7F3EE));
    case 'sweetCupcake':
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.52, p.w * 0.36, p.h * 0.24), p.w * 0.06, const Color(0xFFF3B89A));
      p.circle(Offset(p.w * 0.5, p.h * 0.42), p.w * 0.18, const Color(0xFFF0A8C4));
    case 'sweetPudding':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.58), width: p.w * 0.5, height: p.h * 0.28), const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.62, p.w * 0.44, p.h * 0.16), p.w * 0.06, const Color(0xFFF7F3EE));
    case 'sweetMacaron':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.42), width: p.w * 0.42, height: p.h * 0.16), const Color(0xFFB79AD4));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.56), width: p.w * 0.42, height: p.h * 0.16), const Color(0xFFB79AD4));
    case 'sweetCandy':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.36, height: p.h * 0.22), const Color(0xFFE58B8B));
      p.blob(_tri(p, Offset(p.w * 0.22, p.h * 0.5), p.w * 0.16, p.h * 0.2), const Color(0xFF89B8E0));
    case 'sweetPie':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.58), width: p.w * 0.62, height: p.h * 0.28), const Color(0xFFE6C25A));
      p.circle(Offset(p.w * 0.5, p.h * 0.48), p.w * 0.08, const Color(0xFFF0A56B));
    case 'sweetBrownie':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.5, height: p.h * 0.32), p.w * 0.06, const Color(0xFF8B5A3C));
    case 'sweetLollipop':
      p.circle(Offset(p.w * 0.5, p.h * 0.36), p.w * 0.2, const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.47, p.h * 0.54, p.w * 0.06, p.h * 0.28), p.w * 0.03, const Color(0xFFF7F3EE));
    case 'sweetPancake':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.52), width: p.w * 0.58, height: p.h * 0.2), const Color(0xFFE6C25A));
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.44), width: p.w * 0.58, height: p.h * 0.2), const Color(0xFFF0D56A));
    case 'sweetGelato':
      p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.5, p.w * 0.24, p.h * 0.28), p.w * 0.06, const Color(0xFFF7F3EE));
      p.circle(Offset(p.w * 0.5, p.h * 0.4), p.w * 0.16, const Color(0xFF7DC8C2));

    case 'roomBedroom':
      p.roundRect(Rect.fromLTWH(p.w * 0.2, p.h * 0.48, p.w * 0.6, p.h * 0.22), p.w * 0.08, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.38, p.w * 0.28, p.h * 0.12), p.w * 0.06, const Color(0xFFF7F3EE));
    case 'roomKitchen':
      p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.5, p.w * 0.68, p.h * 0.22), p.w * 0.06, const Color(0xFFF3B89A));
      p.roundRect(Rect.fromLTWH(p.w * 0.58, p.h * 0.28, p.w * 0.2, p.h * 0.24), p.w * 0.04, const Color(0xFFB7B2B8));
    case 'roomBathroom':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.46, p.w * 0.44, p.h * 0.22), p.w * 0.1, const Color(0xFF89B8E0));
      p.circle(Offset(p.w * 0.5, p.h * 0.32), p.w * 0.1, const Color(0xFFF7F3EE));
    case 'roomLiving':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.5, p.w * 0.64, p.h * 0.2), p.w * 0.08, const Color(0xFFF0A8C4));
      p.roundRect(Rect.fromLTWH(p.w * 0.26, p.h * 0.32, p.w * 0.16, p.h * 0.2), p.w * 0.04, const Color(0xFFC4A484));
    case 'roomHall':
      p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.18, p.w * 0.24, p.h * 0.62), p.w * 0.06, const Color(0xFFF3B89A));
    case 'roomBalcony':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.48, p.w * 0.64, p.h * 0.1), p.w * 0.03, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.2, p.h * 0.58, p.w * 0.08, p.h * 0.18), p.w * 0.02, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.72, p.h * 0.58, p.w * 0.08, p.h * 0.18), p.w * 0.02, const Color(0xFF89B8E0));
    case 'roomDining':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.52), width: p.w * 0.5, height: p.h * 0.22), const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.58, p.w * 0.1, p.h * 0.22), p.w * 0.03, const Color(0xFFC4A484));
    case 'roomKids':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.42, p.w * 0.56, p.h * 0.28), p.w * 0.08, const Color(0xFF8FCB9B));
      p.circle(Offset(p.w * 0.38, p.h * 0.36), p.w * 0.08, const Color(0xFFE58B8B));
    case 'roomStudy':
      p.roundRect(Rect.fromLTWH(p.w * 0.2, p.h * 0.5, p.w * 0.6, p.h * 0.14), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.28, p.w * 0.18, p.h * 0.22), p.w * 0.04, const Color(0xFF89B8E0));
    case 'roomGarage':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.28, p.w * 0.64, p.h * 0.5), p.w * 0.06, const Color(0xFFB7B2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.42, p.w * 0.4, p.h * 0.28), p.w * 0.04, const Color(0xFF5D7AA3));
    case 'roomLaundry':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.3, p.w * 0.44, p.h * 0.46), p.w * 0.08, const Color(0xFF89B8E0));
      p.circle(p.c, p.w * 0.12, const Color(0xFFBFDFF0));
    case 'roomAttic':
      p.blob(_tri(p, Offset(p.w * 0.5, p.h * 0.22), p.w * 0.7, p.h * 0.36), const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.24, p.h * 0.52, p.w * 0.52, p.h * 0.24), p.w * 0.04, const Color(0xFFF3B89A));
    case 'roomBasement':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.38, p.w * 0.64, p.h * 0.36), p.w * 0.06, const Color(0xFF7A6B76));
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.48, p.w * 0.16, p.h * 0.16), p.w * 0.03, const Color(0xFFF0D56A));
    case 'roomPorch':
      p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.52, p.w * 0.68, p.h * 0.12), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.28, p.w * 0.08, p.h * 0.24), p.w * 0.03, const Color(0xFFF3B89A));
    case 'roomCloset':
      p.roundRect(Rect.fromLTWH(p.w * 0.26, p.h * 0.18, p.w * 0.48, p.h * 0.64), p.w * 0.06, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.48, p.h * 0.28, p.w * 0.04, p.h * 0.44), p.w * 0.02, const Color(0xFF5C5560));

    case 'applFridge':
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.14, p.w * 0.4, p.h * 0.7), p.w * 0.08, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.2, p.w * 0.32, p.h * 0.22), p.w * 0.04, const Color(0xFFBFDFF0));
    case 'applWasher':
      p.roundRect(Rect.fromLTWH(p.w * 0.26, p.h * 0.18, p.w * 0.48, p.h * 0.64), p.w * 0.1, const Color(0xFF89B8E0));
      p.circle(Offset(p.w * 0.5, p.h * 0.56), p.w * 0.16, const Color(0xFFBFDFF0));
    case 'applTv':
      p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.24, p.w * 0.68, p.h * 0.42), p.w * 0.06, const Color(0xFF5C5560));
      p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.66, p.w * 0.16, p.h * 0.1), p.w * 0.03, const Color(0xFFB7B2B8));
    case 'applVacuum':
      p.circle(Offset(p.w * 0.38, p.h * 0.62), p.w * 0.16, const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.48, p.h * 0.28, p.w * 0.1, p.h * 0.32), p.w * 0.04, const Color(0xFF5C5560));
    case 'applMicrowave':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.32, p.w * 0.64, p.h * 0.36), p.w * 0.08, const Color(0xFFB7B2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.24, p.h * 0.38, p.w * 0.36, p.h * 0.24), p.w * 0.04, const Color(0xFF5C5560));
    case 'applIron':
      p.oval(Rect.fromLTWH(p.w * 0.22, p.h * 0.48, p.w * 0.56, p.h * 0.2), const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.4, p.h * 0.32, p.w * 0.2, p.h * 0.2), p.w * 0.06, const Color(0xFFB7B2B8));
    case 'applOven':
      p.roundRect(Rect.fromLTWH(p.w * 0.24, p.h * 0.22, p.w * 0.52, p.h * 0.56), p.w * 0.08, const Color(0xFFB7B2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.38, p.w * 0.36, p.h * 0.28), p.w * 0.04, const Color(0xFF5C5560));
    case 'applToaster':
      p.roundRect(Rect.fromLTWH(p.w * 0.24, p.h * 0.4, p.w * 0.52, p.h * 0.28), p.w * 0.08, const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.3, p.w * 0.1, p.h * 0.14), p.w * 0.03, const Color(0xFFF3B89A));
    case 'applBlender':
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.22, p.w * 0.32, p.h * 0.36), p.w * 0.1, const Color(0xFF7DC8C2));
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.56, p.w * 0.36, p.h * 0.22), p.w * 0.08, const Color(0xFF5C5560));
    case 'applFan':
      p.circle(p.c, p.w * 0.28, const Color(0xFF89B8E0));
      p.circle(p.c, p.w * 0.06, const Color(0xFF5C5560));
    case 'applAc':
      p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.36, p.w * 0.68, p.h * 0.28), p.w * 0.08, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.24, p.h * 0.46, p.w * 0.52, p.h * 0.06), p.w * 0.03, const Color(0xFF89B8E0));
    case 'applDishwasher':
      p.roundRect(Rect.fromLTWH(p.w * 0.26, p.h * 0.18, p.w * 0.48, p.h * 0.64), p.w * 0.08, const Color(0xFFB7B2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.3, p.w * 0.32, p.h * 0.36), p.w * 0.04, const Color(0xFF89B8E0));
    case 'applHairdryer':
      p.oval(Rect.fromLTWH(p.w * 0.18, p.h * 0.36, p.w * 0.46, p.h * 0.24), const Color(0xFFF0A8C4));
      p.roundRect(Rect.fromLTWH(p.w * 0.58, p.h * 0.5, p.w * 0.1, p.h * 0.24), p.w * 0.04, const Color(0xFF5C5560));
    case 'applKettle':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.46, p.h * 0.54), width: p.w * 0.4, height: p.h * 0.36), const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.62, p.h * 0.44, p.w * 0.16, p.h * 0.08), p.w * 0.04, const Color(0xFF5C5560));
    case 'applMixer':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.52, p.w * 0.28, p.h * 0.22), p.w * 0.08, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.5, p.h * 0.22, p.w * 0.12, p.h * 0.36), p.w * 0.04, const Color(0xFFE58B8B));

    case 'gardenPot':
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.48, p.w * 0.36, p.h * 0.3), p.w * 0.08, const Color(0xFFE58B8B));
      p.circle(Offset(p.w * 0.5, p.h * 0.36), p.w * 0.16, const Color(0xFF8FCB9B));
    case 'gardenCan':
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.4, p.w * 0.36, p.h * 0.28), p.w * 0.1, const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.6, p.h * 0.36, p.w * 0.18, p.h * 0.08), p.w * 0.04, const Color(0xFF89B8E0));
    case 'gardenTree':
      p.roundRect(Rect.fromLTWH(p.w * 0.44, p.h * 0.52, p.w * 0.12, p.h * 0.3), p.w * 0.04, const Color(0xFFC4A484));
      p.circle(Offset(p.w * 0.5, p.h * 0.36), p.w * 0.24, const Color(0xFF8FCB9B));
    case 'gardenSwing':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.18, p.w * 0.08, p.h * 0.5), p.w * 0.03, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.7, p.h * 0.18, p.w * 0.08, p.h * 0.5), p.w * 0.03, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.58, p.w * 0.36, p.h * 0.1), p.w * 0.04, const Color(0xFFF0A56B));
    case 'gardenFence':
      for (final x in [0.22, 0.4, 0.58, 0.76]) {
        p.roundRect(Rect.fromLTWH(p.w * x, p.h * 0.32, p.w * 0.1, p.h * 0.42), p.w * 0.03, const Color(0xFFF3B89A));
      }
    case 'gardenGrass':
      p.oval(Rect.fromLTWH(p.w * 0.12, p.h * 0.58, p.w * 0.76, p.h * 0.18), const Color(0xFF8FCB9B));
      p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.36, p.w * 0.06, p.h * 0.24), p.w * 0.03, const Color(0xFF8FCB9B));
    case 'gardenShovel':
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.14, p.w * 0.08, p.h * 0.42), p.w * 0.03, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.52, p.w * 0.24, p.h * 0.26), p.w * 0.06, const Color(0xFF89B8E0));
    case 'gardenRake':
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.14, p.w * 0.08, p.h * 0.5), p.w * 0.03, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.62, p.w * 0.44, p.h * 0.08), p.w * 0.03, const Color(0xFF5C5560));
    case 'gardenHose':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.42, height: p.h * 0.42), const Color(0xFF7DC8C2));
    case 'gardenWheelbarrow':
      p.circle(Offset(p.w * 0.34, p.h * 0.68), p.w * 0.1, const Color(0xFF5C5560));
      p.roundRect(Rect.fromLTWH(p.w * 0.28, p.h * 0.4, p.w * 0.46, p.h * 0.2), p.w * 0.08, const Color(0xFFE58B8B));
    case 'gardenBench':
      p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.46, p.w * 0.64, p.h * 0.1), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.24, p.h * 0.56, p.w * 0.08, p.h * 0.2), p.w * 0.03, const Color(0xFFC4A484));
    case 'gardenBirdhouse':
      p.blob(_tri(p, Offset(p.w * 0.5, p.h * 0.22), p.w * 0.5, p.h * 0.22), const Color(0xFFE58B8B));
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.4, p.w * 0.36, p.h * 0.32), p.w * 0.06, const Color(0xFFF3B89A));
      p.circle(Offset(p.w * 0.5, p.h * 0.54), p.w * 0.06, const Color(0xFF5C5560));
    case 'gardenPath':
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.18, p.w * 0.32, p.h * 0.64), p.w * 0.08, const Color(0xFFC4A484));
    case 'gardenGreenhouse':
      p.blob(_tri(p, Offset(p.w * 0.5, p.h * 0.18), p.w * 0.7, p.h * 0.28), const Color(0xFF8FCB9B));
      p.roundRect(Rect.fromLTWH(p.w * 0.2, p.h * 0.42, p.w * 0.6, p.h * 0.36), p.w * 0.06, const Color(0xFFB7E3D0));
    case 'gardenFlowerbed':
      p.oval(Rect.fromLTWH(p.w * 0.16, p.h * 0.58, p.w * 0.68, p.h * 0.18), const Color(0xFFC4A484));
      p.circle(Offset(p.w * 0.36, p.h * 0.46), p.w * 0.08, const Color(0xFFE58B8B));
      p.circle(Offset(p.w * 0.52, p.h * 0.4), p.w * 0.08, const Color(0xFFF0D56A));
      p.circle(Offset(p.w * 0.66, p.h * 0.48), p.w * 0.08, const Color(0xFFB79AD4));

    case 'petCat':
      _petCat(p, const Color(0xFFF0A56B));
    case 'petDog':
      _petDog(p, const Color(0xFFC4A484));
    case 'petHamster':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.5, height: p.h * 0.36), const Color(0xFFF3B89A));
      p.circle(Offset(p.w * 0.32, p.h * 0.36), p.w * 0.08, const Color(0xFFF3B89A));
    case 'petParakeet':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.5), width: p.w * 0.28, height: p.h * 0.42), const Color(0xFF8FCB9B));
      p.circle(Offset(p.w * 0.5, p.h * 0.28), p.w * 0.1, const Color(0xFF8FCB9B));
    case 'petGoldfish':
      _seaFish(p, const Color(0xFFF0A56B), small: true);
    case 'petRabbit':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.58), width: p.w * 0.42, height: p.h * 0.32), const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.18, p.w * 0.1, p.h * 0.32), p.w * 0.05, const Color(0xFFF0A8C4));
      p.roundRect(Rect.fromLTWH(p.w * 0.56, p.h * 0.18, p.w * 0.1, p.h * 0.32), p.w * 0.05, const Color(0xFFF0A8C4));
    case 'petTurtle':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.5, height: p.h * 0.32), const Color(0xFF8FCB9B));
      p.circle(Offset(p.w * 0.78, p.h * 0.5), p.w * 0.08, const Color(0xFF8FCB9B));
    case 'petGuinea':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.56, height: p.h * 0.34), const Color(0xFFC4A484));
    case 'petKitten':
      _petCat(p, const Color(0xFFF0A8C4), small: true);
    case 'petPuppy':
      _petDog(p, const Color(0xFFF3B89A), small: true);
    case 'petMouse':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.4, height: p.h * 0.24), const Color(0xFFB7B2B8));
      p.circle(Offset(p.w * 0.28, p.h * 0.38), p.w * 0.08, const Color(0xFFB7B2B8));
    case 'petCanary':
      p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.36, height: p.h * 0.28), const Color(0xFFF0D56A));
      p.circle(Offset(p.w * 0.7, p.h * 0.46), p.w * 0.08, const Color(0xFFF0D56A));
    case 'petLizard':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.46, p.h * 0.5), width: p.w * 0.5, height: p.h * 0.18), const Color(0xFF8FCB9B));
      p.roundRect(Rect.fromLTWH(p.w * 0.68, p.h * 0.48, p.w * 0.18, p.h * 0.08), p.w * 0.04, const Color(0xFF8FCB9B));
    case 'petBowl':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.58), width: p.w * 0.5, height: p.h * 0.22), const Color(0xFFE58B8B));
    case 'petCage':
      p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.22, p.w * 0.56, p.h * 0.56), p.w * 0.08, const Color(0xFFB7B2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.36, p.h * 0.3, p.w * 0.06, p.h * 0.4), p.w * 0.02, const Color(0xFF5C5560));

    case 'utensilSpoon':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.32), width: p.w * 0.28, height: p.h * 0.22), const Color(0xFFB7B2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.4, p.w * 0.08, p.h * 0.42), p.w * 0.04, const Color(0xFFB7B2B8));
    case 'utensilFork':
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.42, p.w * 0.08, p.h * 0.4), p.w * 0.04, const Color(0xFFB7B2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.36, p.h * 0.18, p.w * 0.08, p.h * 0.28), p.w * 0.03, const Color(0xFFB7B2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.56, p.h * 0.18, p.w * 0.08, p.h * 0.28), p.w * 0.03, const Color(0xFFB7B2B8));
    case 'utensilKnife':
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.16, p.w * 0.1, p.h * 0.4), p.w * 0.04, const Color(0xFFF7F3EE));
      p.roundRect(Rect.fromLTWH(p.w * 0.44, p.h * 0.54, p.w * 0.14, p.h * 0.26), p.w * 0.04, const Color(0xFFC4A484));
    case 'utensilPlate':
      p.circle(p.c, p.w * 0.3, const Color(0xFFF7F3EE));
      p.circle(p.c, p.w * 0.16, const Color(0xFFE8D5C4));
    case 'utensilBowl':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.56), width: p.w * 0.58, height: p.h * 0.28), const Color(0xFFF7F3EE));
    case 'utensilCup':
      p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.3, p.w * 0.32, p.h * 0.36), p.w * 0.1, const Color(0xFFF7F3EE));
      p.oval(Rect.fromLTWH(p.w * 0.6, p.h * 0.38, p.w * 0.14, p.h * 0.18), const Color(0xFFF7F3EE));
    case 'utensilGlass':
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.22, p.w * 0.32, p.h * 0.5), p.w * 0.08, const Color(0xFFBFDFF0));
    case 'utensilMug':
      p.roundRect(Rect.fromLTWH(p.w * 0.26, p.h * 0.3, p.w * 0.4, p.h * 0.4), p.w * 0.1, const Color(0xFFE58B8B));
      p.oval(Rect.fromLTWH(p.w * 0.62, p.h * 0.4, p.w * 0.16, p.h * 0.2), const Color(0xFFE58B8B));
    case 'utensilPitcher':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.46, p.h * 0.52), width: p.w * 0.36, height: p.h * 0.42), const Color(0xFF89B8E0));
      p.roundRect(Rect.fromLTWH(p.w * 0.62, p.h * 0.34, p.w * 0.16, p.h * 0.1), p.w * 0.04, const Color(0xFF89B8E0));
    case 'utensilTray':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.72, height: p.h * 0.28), p.w * 0.1, const Color(0xFFC4A484));
    case 'utensilNapkin':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.5, height: p.h * 0.5), p.w * 0.08, const Color(0xFFF7F3EE));
    case 'utensilStraw':
      p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.16, p.w * 0.08, p.h * 0.68), p.w * 0.04, const Color(0xFF89B8E0));
    case 'utensilChopsticks':
      p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.16, p.w * 0.08, p.h * 0.68), p.w * 0.04, const Color(0xFFC4A484));
      p.roundRect(Rect.fromLTWH(p.w * 0.56, p.h * 0.16, p.w * 0.08, p.h * 0.68), p.w * 0.04, const Color(0xFFC4A484));
    case 'utensilTeaspoon':
      p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.34), width: p.w * 0.2, height: p.h * 0.16), const Color(0xFFB7B2B8));
      p.roundRect(Rect.fromLTWH(p.w * 0.47, p.h * 0.4, p.w * 0.06, p.h * 0.36), p.w * 0.03, const Color(0xFFB7B2B8));
    case 'utensilPlacemat':
      p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.7, height: p.h * 0.46), p.w * 0.1, const Color(0xFF8FCB9B));
    default:
      return false;
  }
  return true;
}

void _bug(
  PictogramPen p, {
  required Color body,
  required Color head,
  int spots = 0,
  bool stripes = false,
  bool wings = false,
  bool tiny = false,
  bool extra = false,
  bool longLegs = false,
  bool long = false,
  Color? glow,
}) {
  final scale = tiny ? 0.78 : 1.0;
  final bodyH = long ? 0.46 : 0.34;
  p.oval(
    Rect.fromCenter(
      center: Offset(p.w * 0.5, p.h * (tiny ? 0.58 : 0.56)),
      width: p.w * 0.42 * scale,
      height: p.h * bodyH * scale,
    ),
    body,
  );
  p.circle(Offset(p.w * 0.5, p.h * (tiny ? 0.36 : 0.32)), p.w * 0.12 * scale, head);
  p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.16, p.w * 0.04, p.h * 0.12), p.w * 0.02, head);
  p.roundRect(Rect.fromLTWH(p.w * 0.58, p.h * 0.16, p.w * 0.04, p.h * 0.12), p.w * 0.02, head);
  if (wings) {
    p.oval(Rect.fromLTWH(p.w * 0.14, p.h * 0.36, p.w * 0.28, p.h * 0.16), const Color(0xAAF7F3EE));
    p.oval(Rect.fromLTWH(p.w * 0.58, p.h * 0.36, p.w * 0.28, p.h * 0.16), const Color(0xAAF7F3EE));
  }
  if (stripes) {
    p.roundRect(Rect.fromLTWH(p.w * 0.34, p.h * 0.5, p.w * 0.32, p.h * 0.05), p.w * 0.02, const Color(0xFF5C5560));
  }
  for (var i = 0; i < spots; i++) {
    p.circle(Offset(p.w * (0.4 + (i % 2) * 0.18), p.h * (0.5 + (i ~/ 2) * 0.1)), p.w * 0.035, const Color(0xFF5C5560));
  }
  if (longLegs) {
    p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.58, p.w * 0.22, p.h * 0.06), p.w * 0.03, head);
  }
  if (extra) {
    p.circle(Offset(p.w * 0.5, p.h * 0.7), p.w * 0.08 * scale, body);
  }
  if (glow != null) {
    p.circle(Offset(p.w * 0.5, p.h * 0.7), p.w * 0.08, glow);
  }
}

void _snail(PictogramPen p, Color body, Color shell) {
  p.oval(Rect.fromLTWH(p.w * 0.18, p.h * 0.58, p.w * 0.46, p.h * 0.16), body);
  p.circle(Offset(p.w * 0.62, p.h * 0.48), p.w * 0.2, shell);
}

void _caterpillar(PictogramPen p, Color color) {
  for (var i = 0; i < 5; i++) {
    p.circle(Offset(p.w * (0.22 + i * 0.14), p.h * 0.52), p.w * 0.1, color);
  }
}

void _spider(PictogramPen p) {
  p.circle(p.c, p.w * 0.14, const Color(0xFF5C5560));
  for (final y in [0.38, 0.5, 0.62, 0.72]) {
    p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * y, p.w * 0.22, p.h * 0.04), p.w * 0.02, const Color(0xFF5C5560));
    p.roundRect(Rect.fromLTWH(p.w * 0.62, p.h * y, p.w * 0.22, p.h * 0.04), p.w * 0.02, const Color(0xFF5C5560));
  }
}

void _worm(PictogramPen p, Color color) {
  p.oval(Rect.fromLTWH(p.w * 0.18, p.h * 0.44, p.w * 0.64, p.h * 0.16), color);
}

void _seaFish(
  PictogramPen p,
  Color color, {
  bool fat = false,
  bool smile = false,
  bool fin = false,
  bool stripes = false,
  bool spout = false,
  bool small = false,
}) {
  final w = small ? 0.42 : (fat ? 0.62 : 0.52);
  p.oval(Rect.fromCenter(center: Offset(p.w * 0.46, p.h * 0.5), width: p.w * w, height: p.h * (fat ? 0.36 : 0.28)), color);
  p.blob(_tri(p, Offset(p.w * 0.16, p.h * 0.5), p.w * 0.2, p.h * 0.22), color);
  if (fin) {
    p.blob(_tri(p, Offset(p.w * 0.5, p.h * 0.28), p.w * 0.16, p.h * 0.16), color);
  }
  if (stripes) {
    p.roundRect(Rect.fromLTWH(p.w * 0.4, p.h * 0.4, p.w * 0.06, p.h * 0.2), p.w * 0.02, const Color(0xFFF7F3EE));
  }
  if (spout) {
    p.roundRect(Rect.fromLTWH(p.w * 0.58, p.h * 0.18, p.w * 0.06, p.h * 0.16), p.w * 0.03, const Color(0xFFBFDFF0));
  }
  if (smile) {
    p.circle(Offset(p.w * 0.62, p.h * 0.46), p.w * 0.03, const Color(0xFF5C5560));
  }
}

void _octopus(PictogramPen p, Color color) {
  p.circle(Offset(p.w * 0.5, p.h * 0.36), p.w * 0.2, color);
  for (var i = 0; i < 4; i++) {
    p.roundRect(Rect.fromLTWH(p.w * (0.22 + i * 0.14), p.h * 0.5, p.w * 0.1, p.h * 0.3), p.w * 0.05, color);
  }
}

void _starFish(PictogramPen p, Color color) {
  _worldStar(p, p.c, p.w * 0.32, color);
}

void _crab(PictogramPen p, Color color, {bool lobster = false}) {
  p.oval(Rect.fromCenter(center: p.c, width: p.w * (lobster ? 0.36 : 0.46), height: p.h * 0.28), color);
  p.roundRect(Rect.fromLTWH(p.w * 0.1, p.h * 0.4, p.w * 0.18, p.h * 0.1), p.w * 0.04, color);
  p.roundRect(Rect.fromLTWH(p.w * 0.72, p.h * 0.4, p.w * 0.18, p.h * 0.1), p.w * 0.04, color);
}

void _seahorse(PictogramPen p, Color color) {
  p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.28, p.w * 0.16, p.h * 0.42), p.w * 0.08, color);
  p.circle(Offset(p.w * 0.62, p.h * 0.28), p.w * 0.1, color);
  p.oval(Rect.fromLTWH(p.w * 0.34, p.h * 0.64, p.w * 0.22, p.h * 0.16), color);
}

void _jelly(PictogramPen p, Color color) {
  p.oval(Rect.fromLTWH(p.w * 0.24, p.h * 0.22, p.w * 0.52, p.h * 0.28), color);
  for (var i = 0; i < 4; i++) {
    p.roundRect(Rect.fromLTWH(p.w * (0.3 + i * 0.12), p.h * 0.48, p.w * 0.06, p.h * 0.28), p.w * 0.03, color);
  }
}

void _seal(PictogramPen p, Color color) {
  p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.56), width: p.w * 0.58, height: p.h * 0.28), color);
  p.circle(Offset(p.w * 0.74, p.h * 0.48), p.w * 0.1, color);
}

void _ray(PictogramPen p, Color color) {
  p.blob(_tri(p, Offset(p.w * 0.5, p.h * 0.28), p.w * 0.7, p.h * 0.46), color);
}

void _coral(PictogramPen p) {
  p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.4, p.w * 0.1, p.h * 0.36), p.w * 0.04, const Color(0xFFE58B8B));
  p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.28, p.w * 0.1, p.h * 0.48), p.w * 0.04, const Color(0xFFF0A8C4));
  p.roundRect(Rect.fromLTWH(p.w * 0.62, p.h * 0.46, p.w * 0.1, p.h * 0.3), p.w * 0.04, const Color(0xFFB79AD4));
}

void _shell(PictogramPen p, Color color) {
  p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.5, height: p.h * 0.36), color);
}

void _penguin(PictogramPen p) {
  p.oval(Rect.fromCenter(center: p.c, width: p.w * 0.36, height: p.h * 0.56), const Color(0xFF5C5560));
  p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.56), width: p.w * 0.22, height: p.h * 0.32), const Color(0xFFF7F3EE));
  p.circle(Offset(p.w * 0.5, p.h * 0.28), p.w * 0.12, const Color(0xFF5C5560));
}

void _flower(
  PictogramPen p,
  Color petal, {
  Color center = const Color(0xFFF0D56A),
  int petals = 6,
  bool full = false,
  bool big = false,
  bool tall = false,
  bool fancy = false,
  bool thin = false,
  bool ruffle = false,
  bool small = false,
}) {
  p.roundRect(
    Rect.fromLTWH(p.w * 0.47, p.h * (tall ? 0.48 : 0.52), p.w * 0.06, p.h * 0.32),
    p.w * 0.03,
    const Color(0xFF8FCB9B),
  );
  final radius = p.w * (big ? 0.16 : (small ? 0.1 : 0.13));
  for (var i = 0; i < petals; i++) {
    final a = -math.pi / 2 + i * 2 * math.pi / petals;
    p.oval(
      Rect.fromCenter(
        center: Offset(p.w * 0.5 + math.cos(a) * radius * 1.4, p.h * 0.4 + math.sin(a) * radius * 1.4),
        width: radius * (thin ? 0.9 : 1.4) * (ruffle ? 1.2 : 1),
        height: radius * (fancy ? 1.6 : 1.2),
      ),
      petal,
    );
  }
  p.circle(Offset(p.w * 0.5, p.h * 0.4), radius * (full ? 1.1 : 0.7), center);
}

void _tulip(PictogramPen p, Color color) {
  p.roundRect(Rect.fromLTWH(p.w * 0.47, p.h * 0.5, p.w * 0.06, p.h * 0.32), p.w * 0.03, const Color(0xFF8FCB9B));
  p.blob(_tri(p, Offset(p.w * 0.5, p.h * 0.22), p.w * 0.36, p.h * 0.36), color);
}

void _lavender(PictogramPen p) {
  p.roundRect(Rect.fromLTWH(p.w * 0.47, p.h * 0.4, p.w * 0.06, p.h * 0.42), p.w * 0.03, const Color(0xFF8FCB9B));
  for (var i = 0; i < 5; i++) {
    p.circle(Offset(p.w * 0.5, p.h * (0.2 + i * 0.08)), p.w * 0.07, const Color(0xFFB79AD4));
  }
}

void _dandelion(PictogramPen p) {
  p.roundRect(Rect.fromLTWH(p.w * 0.47, p.h * 0.5, p.w * 0.06, p.h * 0.32), p.w * 0.03, const Color(0xFF8FCB9B));
  p.circle(Offset(p.w * 0.5, p.h * 0.36), p.w * 0.18, const Color(0xFFF7F3EE));
}

void _lotus(PictogramPen p) {
  p.oval(Rect.fromLTWH(p.w * 0.18, p.h * 0.58, p.w * 0.64, p.h * 0.14), const Color(0xFF89B8E0));
  _flower(p, const Color(0xFFF0A8C4), petals: 8, small: true);
}

void _bluebell(PictogramPen p) {
  p.roundRect(Rect.fromLTWH(p.w * 0.47, p.h * 0.28, p.w * 0.06, p.h * 0.42), p.w * 0.03, const Color(0xFF8FCB9B));
  p.oval(Rect.fromLTWH(p.w * 0.4, p.h * 0.52, p.w * 0.2, p.h * 0.22), const Color(0xFF89B8E0));
}

void _piano(PictogramPen p) {
  p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.36, p.w * 0.68, p.h * 0.28), p.w * 0.06, const Color(0xFF5C5560));
  p.roundRect(Rect.fromLTWH(p.w * 0.2, p.h * 0.42, p.w * 0.6, p.h * 0.16), p.w * 0.02, const Color(0xFFF7F3EE));
}

void _guitar(PictogramPen p, Color color, {bool slim = false, bool small = false}) {
  p.oval(
    Rect.fromCenter(
      center: Offset(p.w * 0.5, p.h * 0.58),
      width: p.w * (small ? 0.32 : (slim ? 0.28 : 0.42)),
      height: p.h * 0.36,
    ),
    color,
  );
  p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.14, p.w * 0.08, p.h * 0.36), p.w * 0.03, color);
}

void _flute(PictogramPen p, Color color) {
  p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.78, height: p.h * 0.1), p.w * 0.05, color);
}

void _drumKit(PictogramPen p) {
  p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.42), width: p.w * 0.56, height: p.h * 0.22), const Color(0xFFE58B8B));
  p.roundRect(Rect.fromLTWH(p.w * 0.24, p.h * 0.42, p.w * 0.52, p.h * 0.24), p.w * 0.04, const Color(0xFFE58B8B));
}

void _trumpet(PictogramPen p) {
  p.roundRect(Rect.fromLTWH(p.w * 0.16, p.h * 0.46, p.w * 0.5, p.h * 0.1), p.w * 0.04, const Color(0xFFE6C25A));
  p.blob(_tri(p, Offset(p.w * 0.82, p.h * 0.5), p.w * 0.2, p.h * 0.24), const Color(0xFFE6C25A));
}

void _harp(PictogramPen p) {
  p.oval(Rect.fromLTWH(p.w * 0.28, p.h * 0.18, p.w * 0.2, p.h * 0.64), const Color(0xFFE6C25A));
  p.roundRect(Rect.fromLTWH(p.w * 0.44, p.h * 0.22, p.w * 0.28, p.h * 0.08), p.w * 0.03, const Color(0xFFE6C25A));
}

void _sax(PictogramPen p) {
  p.roundRect(Rect.fromLTWH(p.w * 0.3, p.h * 0.18, p.w * 0.12, p.h * 0.36), p.w * 0.06, const Color(0xFFE6C25A));
  p.oval(Rect.fromLTWH(p.w * 0.28, p.h * 0.48, p.w * 0.4, p.h * 0.28), const Color(0xFFE6C25A));
}

void _triInst(PictogramPen p) {
  p.blob(_tri(p, Offset(p.w * 0.5, p.h * 0.28), p.w * 0.5, p.h * 0.42), const Color(0xFFE6C25A));
}

void _tambourine(PictogramPen p) {
  p.circle(p.c, p.w * 0.28, const Color(0xFFF0A56B));
  p.circle(p.c, p.w * 0.14, const Color(0xFFF7F3EE));
}

void _accordion(PictogramPen p) {
  p.roundRect(Rect.fromLTWH(p.w * 0.18, p.h * 0.32, p.w * 0.64, p.h * 0.36), p.w * 0.06, const Color(0xFFE58B8B));
  p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.36, p.w * 0.36, p.h * 0.28), p.w * 0.04, const Color(0xFFF3B89A));
}

void _bell(PictogramPen p, Color color) {
  p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.46), width: p.w * 0.4, height: p.h * 0.4), color);
  p.circle(Offset(p.w * 0.5, p.h * 0.7), p.w * 0.05, color);
}

void _maracas(PictogramPen p) {
  p.circle(Offset(p.w * 0.36, p.h * 0.36), p.w * 0.12, const Color(0xFFE58B8B));
  p.roundRect(Rect.fromLTWH(p.w * 0.32, p.h * 0.46, p.w * 0.08, p.h * 0.28), p.w * 0.03, const Color(0xFFC4A484));
  p.circle(Offset(p.w * 0.64, p.h * 0.36), p.w * 0.12, const Color(0xFF89B8E0));
  p.roundRect(Rect.fromLTWH(p.w * 0.6, p.h * 0.46, p.w * 0.08, p.h * 0.28), p.w * 0.03, const Color(0xFFC4A484));
}

void _rocket(PictogramPen p) {
  p.blob(_tri(p, Offset(p.w * 0.5, p.h * 0.16), p.w * 0.28, p.h * 0.28), const Color(0xFFE58B8B));
  p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.32, p.w * 0.24, p.h * 0.36), p.w * 0.08, const Color(0xFFF7F3EE));
  p.blob(_tri(p, Offset(p.w * 0.28, p.h * 0.72), p.w * 0.16, p.h * 0.18), const Color(0xFF89B8E0));
}

void _alien(PictogramPen p) {
  p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.36), width: p.w * 0.4, height: p.h * 0.32), const Color(0xFF8FCB9B));
  p.roundRect(Rect.fromLTWH(p.w * 0.38, p.h * 0.52, p.w * 0.24, p.h * 0.24), p.w * 0.08, const Color(0xFF8FCB9B));
}

void _satellite(PictogramPen p) {
  p.roundRect(Rect.fromCenter(center: p.c, width: p.w * 0.22, height: p.h * 0.22), p.w * 0.04, const Color(0xFFB7B2B8));
  p.roundRect(Rect.fromLTWH(p.w * 0.12, p.h * 0.42, p.w * 0.24, p.h * 0.16), p.w * 0.03, const Color(0xFF89B8E0));
  p.roundRect(Rect.fromLTWH(p.w * 0.64, p.h * 0.42, p.w * 0.24, p.h * 0.16), p.w * 0.03, const Color(0xFF89B8E0));
}

void _telescope(PictogramPen p) {
  p.roundRect(Rect.fromLTWH(p.w * 0.22, p.h * 0.4, p.w * 0.56, p.h * 0.14), p.w * 0.06, const Color(0xFF5C5560));
  p.roundRect(Rect.fromLTWH(p.w * 0.42, p.h * 0.54, p.w * 0.08, p.h * 0.24), p.w * 0.03, const Color(0xFFC4A484));
}

void _ufo(PictogramPen p) {
  p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.52), width: p.w * 0.64, height: p.h * 0.2), const Color(0xFFB7B2B8));
  p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.42), width: p.w * 0.32, height: p.h * 0.18), const Color(0xFF7DC8C2));
}

void _dino(
  PictogramPen p,
  Color color, {
  bool shortArms = false,
  int horns = 0,
  bool plates = false,
  bool longNeck = false,
  bool wings = false,
  bool slim = false,
  bool sail = false,
  bool armor = false,
  bool crest = false,
}) {
  p.oval(
    Rect.fromCenter(
      center: Offset(p.w * 0.5, p.h * 0.58),
      width: p.w * (slim ? 0.42 : 0.5),
      height: p.h * 0.28,
    ),
    color,
  );
  final headY = longNeck ? 0.22 : 0.34;
  p.circle(Offset(p.w * 0.72, p.h * headY), p.w * 0.1, color);
  if (longNeck) {
    p.roundRect(Rect.fromLTWH(p.w * 0.58, p.h * 0.24, p.w * 0.1, p.h * 0.32), p.w * 0.05, color);
  }
  if (shortArms) {
    p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.5, p.w * 0.12, p.h * 0.08), p.w * 0.03, color);
  }
  if (horns > 0) {
    p.roundRect(Rect.fromLTWH(p.w * 0.68, p.h * 0.18, p.w * 0.06, p.h * 0.12), p.w * 0.02, const Color(0xFFF7F3EE));
  }
  if (plates || sail) {
    p.blob(_tri(p, Offset(p.w * 0.42, p.h * 0.32), p.w * 0.16, p.h * 0.18), color);
    p.blob(_tri(p, Offset(p.w * 0.54, p.h * 0.28), p.w * 0.16, p.h * 0.18), color);
  }
  if (wings) {
    p.oval(Rect.fromLTWH(p.w * 0.12, p.h * 0.36, p.w * 0.32, p.h * 0.16), color);
  }
  if (armor) {
    p.roundRect(Rect.fromLTWH(p.w * 0.62, p.h * 0.62, p.w * 0.16, p.h * 0.1), p.w * 0.04, color);
  }
  if (crest) {
    p.roundRect(Rect.fromLTWH(p.w * 0.74, p.h * 0.16, p.w * 0.12, p.h * 0.16), p.w * 0.05, color);
  }
}

void _volcano(PictogramPen p) {
  p.blob(_tri(p, Offset(p.w * 0.5, p.h * 0.22), p.w * 0.7, p.h * 0.56), const Color(0xFFC4A484));
  p.circle(Offset(p.w * 0.5, p.h * 0.28), p.w * 0.08, const Color(0xFFE45B6A));
}

void _palm(PictogramPen p) {
  p.roundRect(Rect.fromLTWH(p.w * 0.46, p.h * 0.4, p.w * 0.08, p.h * 0.42), p.w * 0.04, const Color(0xFFC4A484));
  p.oval(Rect.fromLTWH(p.w * 0.22, p.h * 0.22, p.w * 0.28, p.h * 0.16), const Color(0xFF8FCB9B));
  p.oval(Rect.fromLTWH(p.w * 0.5, p.h * 0.18, p.w * 0.28, p.h * 0.16), const Color(0xFF8FCB9B));
}

void _leaf(PictogramPen p, Color color) {
  p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.48), width: p.w * 0.36, height: p.h * 0.5), color);
  p.roundRect(Rect.fromLTWH(p.w * 0.48, p.h * 0.66, p.w * 0.05, p.h * 0.18), p.w * 0.02, const Color(0xFFC4A484));
}

void _petCat(PictogramPen p, Color color, {bool small = false}) {
  final s = small ? 0.86 : 1;
  p.circle(Offset(p.w * 0.5, p.h * 0.5), p.w * 0.22 * s, color);
  p.blob(_tri(p, Offset(p.w * 0.36, p.h * 0.28), p.w * 0.14, p.h * 0.16), color);
  p.blob(_tri(p, Offset(p.w * 0.64, p.h * 0.28), p.w * 0.14, p.h * 0.16), color);
}

void _petDog(PictogramPen p, Color color, {bool small = false}) {
  final s = small ? 0.86 : 1;
  p.oval(Rect.fromCenter(center: Offset(p.w * 0.5, p.h * 0.54), width: p.w * 0.5 * s, height: p.h * 0.32 * s), color);
  p.circle(Offset(p.w * 0.72, p.h * 0.4), p.w * 0.12 * s, color);
}

void _worldStar(PictogramPen p, Offset center, double radius, Color color) {
  final path = Path();
  for (var i = 0; i < 10; i++) {
    final r = i.isEven ? radius : radius * 0.42;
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

Path _tri(PictogramPen p, Offset top, double width, double height) {
  return Path()
    ..moveTo(top.dx, top.dy)
    ..lineTo(top.dx + width / 2, top.dy + height)
    ..lineTo(top.dx - width / 2, top.dy + height)
    ..close();
}
