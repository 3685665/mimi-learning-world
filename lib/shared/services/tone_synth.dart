import 'dart:math' as math;
import 'dart:typed_data';

/// Renders every sound the app makes, offline, as 16 bit PCM WAV bytes.
///
/// Sounds are mixed onto a timeline rather than concatenated, so notes may
/// overlap and ring into each other. Each voice gets a fast attack ramp, a
/// per-partial exponential decay and a short tail fade, which is what keeps the
/// result soft and free of the clicks a raw sine burst produces.
abstract final class ToneSynth {
  static const _sfxRate = 44100;
  static const _musicRate = 22050;

  /// Length of a PCM WAV we synthesised, read from the header.
  static Duration wavDuration(Uint8List bytes) {
    if (bytes.length < 44) {
      return Duration.zero;
    }
    final view = ByteData.sublistView(bytes);
    final byteRate = view.getUint32(28, Endian.little);
    final dataSize = view.getUint32(40, Endian.little);
    if (byteRate == 0 || dataSize == 0) {
      return Duration.zero;
    }
    final ms = ((dataSize * 1000) / byteRate).ceil();
    return Duration(milliseconds: ms.clamp(1, 120000));
  }

  // Partial amplitudes, from the fundamental upwards. Higher partials always
  // decay faster than the fundamental, which is what separates a struck
  // wooden bar from a plain beep.
  static const _marimba = <double>[1, 0.24, 0.08, 0.03];
  static const _bell = <double>[1, 0.5, 0.28, 0.16, 0.09];
  static const _flute = <double>[1, 0.07, 0.03];
  static const _voice = <double>[1, 0.55, 0.32, 0.18, 0.1, 0.05];
  static const _reed = <double>[1, 0.62, 0.42, 0.26, 0.14];

  // Notes, so the sound design below reads musically.
  static const _b3 = 246.94;
  static const _d4 = 293.66;
  static const _c4 = 261.63;
  static const _f4 = 349.23;
  static const _g4 = 392.0;
  static const _a4 = 440.0;
  static const _c5 = 523.25;
  static const _d5 = 587.33;
  static const _e5 = 659.25;
  static const _g5 = 783.99;
  static const _c6 = 1046.5;
  static const _e6 = 1318.51;
  static const _g6 = 1567.98;
  static const _c7 = 2093.0;

  /// Sunny toy pop: soft bubble + bouncy marimba “do–mi–sol” (~0.42 s).
  static Uint8List tap() {
    final mix = _Mix(_sfxRate, 0.44);
    mix.tone(
      at: 0,
      hz: 360,
      toHz: 880,
      seconds: 0.065,
      gain: 0.15,
      decay: 0.036,
      attack: 0.002,
      partials: _marimba,
    );
    mix.noise(
      at: 0,
      seconds: 0.035,
      gain: 0.055,
      lowHz: 700,
      highHz: 4800,
      attack: 0.001,
      decay: 0.014,
    );
    mix.tone(
      at: 0.04,
      hz: 260,
      toHz: 440,
      seconds: 0.07,
      gain: 0.14,
      decay: 0.04,
      attack: 0.003,
      partials: _marimba,
    );
    const triad = <double>[_c5, _e5, _g5];
    for (var index = 0; index < triad.length; index++) {
      mix.tone(
        at: 0.07 + 0.055 * index,
        hz: triad[index],
        seconds: 0.28,
        gain: 0.29 - index * 0.02,
        decay: 0.13,
        attack: 0.003,
        partials: _marimba,
      );
    }
    mix.tone(
      at: 0.19,
      hz: _c6,
      seconds: 0.18,
      gain: 0.09,
      decay: 0.1,
      partials: _bell,
      inharmonic: 0.0007,
    );
    return mix.render();
  }

  static Uint8List success() {
    final mix = _Mix(_sfxRate, 0.62);
    mix.tone(at: 0, hz: _e5, seconds: 0.4, gain: 0.34, decay: 0.16);
    mix.tone(at: 0.085, hz: _g5, seconds: 0.5, gain: 0.34, decay: 0.2);
    mix.tone(
      at: 0.085,
      hz: _c6,
      seconds: 0.52,
      gain: 0.12,
      decay: 0.34,
      partials: _bell,
      inharmonic: 0.0008,
    );
    return mix.render();
  }

  static Uint8List miss() {
    final mix = _Mix(_sfxRate, 0.52);
    mix.tone(at: 0, hz: _d4, seconds: 0.26, gain: 0.2, decay: 0.1);
    mix.tone(at: 0.1, hz: _b3, seconds: 0.38, gain: 0.18, decay: 0.15);
    return mix.render();
  }

  static Uint8List celebrate() {
    final mix = _Mix(_sfxRate, 1.5);
    const steps = <double>[_c5, _e5, _g5, _c6];
    for (var index = 0; index < steps.length; index++) {
      mix.tone(
        at: 0.085 * index,
        hz: steps[index],
        seconds: 0.7,
        gain: 0.3,
        decay: 0.22,
      );
    }
    mix.tone(
      at: 0.28,
      hz: _c6,
      seconds: 1.15,
      gain: 0.16,
      decay: 0.55,
      partials: _bell,
      inharmonic: 0.0009,
    );
    mix.tone(at: 0.42, hz: _e6, seconds: 0.5, gain: 0.07, decay: 0.2, partials: _bell);
    mix.tone(at: 0.52, hz: _g6, seconds: 0.55, gain: 0.06, decay: 0.24, partials: _bell);
    return mix.render();
  }

  /// Bouncy descending triad — a different win jingle each time.
  static Uint8List celebrate2() {
    final mix = _Mix(_sfxRate, 1.2);
    const steps = <double>[_g5, _e5, _c5, _g4];
    for (var index = 0; index < steps.length; index++) {
      mix.tone(
        at: 0.09 * index,
        hz: steps[index],
        seconds: 0.55,
        gain: 0.28,
        decay: 0.18,
        partials: _marimba,
      );
    }
    mix.tone(at: 0.36, hz: _c5, seconds: 0.9, gain: 0.14, decay: 0.4, partials: _bell);
    return mix.render();
  }

  /// Sparkly arpeggio — third celebration flavour.
  static Uint8List celebrate3() {
    final mix = _Mix(_sfxRate, 1.35);
    const steps = <double>[_e5, _g5, _b3 * 2, _c6, _e6];
    for (var index = 0; index < steps.length; index++) {
      mix.tone(
        at: 0.07 * index,
        hz: steps[index],
        seconds: 0.45,
        gain: 0.26,
        decay: 0.16,
        partials: _flute,
      );
    }
    mix.tone(at: 0.34, hz: _g6, seconds: 0.8, gain: 0.1, decay: 0.35, partials: _bell);
    mix.tone(at: 0.42, hz: _c7, seconds: 0.55, gain: 0.07, decay: 0.28, partials: _bell);
    return mix.render();
  }

  static Uint8List sparkle() {
    final mix = _Mix(_sfxRate, 0.42);
    mix.tone(at: 0, hz: _g6, seconds: 0.26, gain: 0.12, decay: 0.09, partials: _bell);
    mix.tone(at: 0.05, hz: _c7, seconds: 0.3, gain: 0.08, decay: 0.11, partials: _bell);
    return mix.render();
  }

  static Uint8List cueChime() {
    final mix = _Mix(_sfxRate, 1.3);
    mix.tone(
      at: 0,
      hz: _c6,
      seconds: 1.2,
      gain: 0.16,
      decay: 0.5,
      partials: _bell,
      inharmonic: 0.001,
    );
    mix.tone(at: 0.12, hz: _g6, seconds: 1.0, gain: 0.07, decay: 0.4, partials: _bell);
    return mix.render();
  }

  static Uint8List cueMeow() {
    final mix = _Mix(_sfxRate, 0.62);
    mix.tone(
      at: 0,
      hz: 590,
      toHz: 880,
      seconds: 0.14,
      gain: 0.16,
      decay: 0.5,
      attack: 0.03,
      partials: _voice,
      vibratoHz: 7,
      vibratoDepth: 0.012,
    );
    mix.tone(
      at: 0.14,
      hz: 880,
      toHz: 610,
      seconds: 0.34,
      gain: 0.16,
      decay: 0.26,
      attack: 0.005,
      partials: _voice,
      vibratoHz: 6,
      vibratoDepth: 0.02,
    );
    return mix.render();
  }

  static Uint8List cueBark() {
    final mix = _Mix(_sfxRate, 0.5);
    for (final at in const [0.0, 0.2]) {
      mix.noise(
        at: at,
        seconds: 0.09,
        gain: 0.16,
        lowHz: 320,
        highHz: 2600,
        attack: 0.003,
        decay: 0.035,
      );
      mix.tone(
        at: at,
        hz: 210,
        toHz: 165,
        seconds: 0.12,
        gain: 0.14,
        decay: 0.05,
        partials: _reed,
      );
    }
    return mix.render();
  }

  static Uint8List cueRoar() {
    final mix = _Mix(_sfxRate, 0.95);
    mix.noise(
      at: 0,
      seconds: 0.8,
      gain: 0.16,
      lowHz: 90,
      highHz: 780,
      attack: 0.09,
      decay: 0.5,
    );
    mix.tone(
      at: 0.02,
      hz: 104,
      toHz: 82,
      seconds: 0.75,
      gain: 0.13,
      decay: 0.45,
      attack: 0.07,
      partials: _reed,
    );
    return mix.render();
  }

  static Uint8List cueChirp() {
    final mix = _Mix(_sfxRate, 0.4);
    for (var index = 0; index < 3; index++) {
      mix.tone(
        at: 0.075 * index,
        hz: 2250,
        toHz: 3150,
        seconds: 0.055,
        gain: 0.075,
        decay: 0.03,
        attack: 0.004,
        partials: _flute,
      );
    }
    return mix.render();
  }

  static Uint8List cueSplash() {
    final mix = _Mix(_sfxRate, 0.65);
    mix.noise(
      at: 0,
      seconds: 0.12,
      gain: 0.15,
      lowHz: 700,
      highHz: 7000,
      attack: 0.002,
      decay: 0.05,
    );
    mix.noise(
      at: 0.05,
      seconds: 0.45,
      gain: 0.09,
      lowHz: 260,
      highHz: 2200,
      attack: 0.01,
      decay: 0.16,
    );
    return mix.render();
  }

  static Uint8List cueRumble() {
    final mix = _Mix(_sfxRate, 1.0);
    mix.tone(
      at: 0,
      hz: 72,
      seconds: 0.9,
      gain: 0.2,
      decay: 0.42,
      attack: 0.06,
      partials: _reed,
    );
    mix.noise(
      at: 0,
      seconds: 0.85,
      gain: 0.06,
      lowHz: 45,
      highHz: 300,
      attack: 0.08,
      decay: 0.4,
    );
    return mix.render();
  }

  static Uint8List cueHonk() {
    final mix = _Mix(_sfxRate, 0.55);
    mix.tone(
      at: 0,
      hz: _g4,
      seconds: 0.2,
      gain: 0.15,
      decay: 0.4,
      attack: 0.012,
      partials: _reed,
    );
    mix.tone(
      at: 0.21,
      hz: 311.13,
      seconds: 0.28,
      gain: 0.14,
      decay: 0.14,
      attack: 0.012,
      partials: _reed,
    );
    return mix.render();
  }

  static Uint8List cueSiren() {
    final mix = _Mix(_sfxRate, 1.0);
    for (var index = 0; index < 2; index++) {
      final at = 0.44 * index;
      mix.tone(
        at: at,
        hz: 680,
        toHz: 1020,
        seconds: 0.21,
        gain: 0.11,
        decay: 0.8,
        attack: 0.02,
        partials: _flute,
      );
      mix.tone(
        at: at + 0.21,
        hz: 1020,
        toHz: 680,
        seconds: 0.21,
        gain: 0.11,
        decay: 0.8,
        attack: 0.01,
        partials: _flute,
      );
    }
    return mix.render();
  }

  static Uint8List cueRain() {
    final mix = _Mix(_sfxRate, 1.4);
    mix.noise(
      at: 0,
      seconds: 1.3,
      gain: 0.085,
      lowHz: 900,
      highHz: 8000,
      attack: 0.18,
      decay: 2.4,
    );
    return mix.render();
  }

  static Uint8List cueWind() {
    final mix = _Mix(_sfxRate, 1.6);
    mix.noise(
      at: 0,
      seconds: 1.5,
      gain: 0.1,
      lowHz: 180,
      highHz: 1300,
      attack: 0.4,
      decay: 1.6,
    );
    return mix.render();
  }

  static Uint8List cueThunder() {
    final mix = _Mix(_sfxRate, 1.5);
    mix.noise(
      at: 0,
      seconds: 1.4,
      gain: 0.19,
      lowHz: 40,
      highHz: 420,
      attack: 0.04,
      decay: 0.55,
    );
    mix.tone(at: 0, hz: 58, seconds: 1.0, gain: 0.1, decay: 0.4, attack: 0.03);
    return mix.render();
  }

  static Uint8List cueNibble() {
    final mix = _Mix(_sfxRate, 0.3);
    mix.tone(at: 0, hz: 940, seconds: 0.06, gain: 0.1, decay: 0.022);
    mix.tone(at: 0.085, hz: 1120, seconds: 0.06, gain: 0.085, decay: 0.022);
    return mix.render();
  }

  static Uint8List cuePop() {
    final mix = _Mix(_sfxRate, 0.3);
    mix.tone(
      at: 0,
      hz: 420,
      toHz: 1250,
      seconds: 0.075,
      gain: 0.14,
      decay: 0.045,
      attack: 0.002,
    );
    mix.noise(
      at: 0,
      seconds: 0.04,
      gain: 0.07,
      lowHz: 900,
      highHz: 6000,
      attack: 0.001,
      decay: 0.015,
    );
    return mix.render();
  }

  static Uint8List cueDrum() {
    final mix = _Mix(_sfxRate, 0.45);
    mix.tone(
      at: 0,
      hz: 130,
      toHz: 62,
      seconds: 0.28,
      gain: 0.24,
      decay: 0.1,
      attack: 0.002,
    );
    mix.noise(
      at: 0,
      seconds: 0.07,
      gain: 0.08,
      lowHz: 120,
      highHz: 1600,
      attack: 0.001,
      decay: 0.025,
    );
    return mix.render();
  }

  static Uint8List cueBuzz() {
    final mix = _Mix(_sfxRate, 0.7);
    mix.tone(
      at: 0,
      hz: 228,
      seconds: 0.6,
      gain: 0.075,
      decay: 1.2,
      attack: 0.04,
      partials: _reed,
      vibratoHz: 24,
      vibratoDepth: 0.03,
    );
    return mix.render();
  }

  static Uint8List cueHoot() {
    final mix = _Mix(_sfxRate, 0.9);
    mix.tone(
      at: 0,
      hz: 430,
      toHz: 398,
      seconds: 0.26,
      gain: 0.14,
      decay: 0.9,
      attack: 0.06,
      partials: _flute,
    );
    mix.tone(
      at: 0.34,
      hz: 398,
      toHz: 366,
      seconds: 0.34,
      gain: 0.13,
      decay: 0.3,
      attack: 0.06,
      partials: _flute,
    );
    return mix.render();
  }

  static Uint8List cueMoo() {
    final mix = _Mix(_sfxRate, 1.0);
    mix.tone(
      at: 0,
      hz: 168,
      toHz: 132,
      seconds: 0.8,
      gain: 0.17,
      decay: 0.45,
      attack: 0.08,
      partials: _voice,
      vibratoHz: 5,
      vibratoDepth: 0.01,
    );
    return mix.render();
  }

  static Uint8List cueNeigh() {
    final mix = _Mix(_sfxRate, 0.85);
    mix.tone(
      at: 0,
      hz: 760,
      toHz: 520,
      seconds: 0.55,
      gain: 0.13,
      decay: 0.3,
      attack: 0.02,
      partials: _voice,
      vibratoHz: 19,
      vibratoDepth: 0.05,
    );
    mix.noise(
      at: 0.5,
      seconds: 0.2,
      gain: 0.05,
      lowHz: 400,
      highHz: 2600,
      attack: 0.02,
      decay: 0.08,
    );
    return mix.render();
  }

  static Uint8List colorSong() {
    return _phrase(const [_c5, _d5, _e5, _g5, _c6]);
  }

  static Uint8List alphabetSong() {
    return _phrase(const [_g4, _a4, _c5, _d5, _e5]);
  }

  static Uint8List _phrase(List<double> notes) {
    final mix = _Mix(_sfxRate, 0.16 * notes.length + 0.6);
    for (var index = 0; index < notes.length; index++) {
      mix.tone(
        at: 0.16 * index,
        hz: notes[index],
        seconds: 0.55,
        gain: 0.26,
        decay: 0.2,
      );
    }
    return mix.render();
  }

  /// Soft ambient bed: slow pads only, with a few quiet hints of melody.
  ///
  /// Notes wrap at the loop boundary so the seam stays inaudible.
  static Uint8List musicLoop() {
    const bar = 5.2;
    final mix = _Mix(_musicRate, bar * 4);

    // Chord roots, one per bar: C, F, G, C — kept low and blurred.
    const roots = <double>[_c4, _f4, _g4, _c4];
    const thirds = <double>[_e5 / 2, _a4, _d5 / 2, _e5 / 2];

    for (var index = 0; index < roots.length; index++) {
      final at = bar * index;
      mix.tone(
        at: at,
        hz: roots[index],
        seconds: bar * 1.15,
        gain: 0.048,
        decay: 3.4,
        attack: 1.1,
        partials: _flute,
        wrap: true,
      );
      mix.tone(
        at: at + 0.08,
        hz: thirds[index],
        seconds: bar * 1.05,
        gain: 0.028,
        decay: 3.0,
        attack: 1.4,
        partials: _flute,
        wrap: true,
      );
    }

    // Sparse, mid-register hints — no bright marimba line.
    const melody = <double?>[
      null, null, _e5, null, //
      null, _d5, null, null, //
      null, null, null, _g5, //
      _c5, null, null, null, //
    ];
    for (var step = 0; step < melody.length; step++) {
      final note = melody[step];
      if (note == null) {
        continue;
      }
      mix.tone(
        at: step * (bar / 4),
        hz: note,
        seconds: 2.0,
        gain: 0.032,
        decay: 0.85,
        attack: 0.35,
        partials: _flute,
        wrap: true,
      );
    }

    return mix.render(headroom: 0.92);
  }
}

/// A mono mixing buffer with a small set of synthesis voices.
class _Mix {
  _Mix(this.rate, double seconds)
      : _buffer = Float32List(math.max(1, (rate * seconds).round()));

  final int rate;
  final Float32List _buffer;
  var _noiseSeed = 0x2F6E2B1;

  /// Adds a pitched voice.
  ///
  /// [partials] gives the amplitude of each harmonic from the fundamental up.
  /// Every harmonic decays faster than the one below it, [decay] being the time
  /// constant of the fundamental. [toHz] sweeps the pitch across the note,
  /// which is what makes the animal cues read as voices rather than beeps.
  void tone({
    required double at,
    required double hz,
    required double seconds,
    double gain = 0.3,
    double decay = 0.3,
    double attack = 0.008,
    double toHz = 0,
    double vibratoHz = 0,
    double vibratoDepth = 0,
    double inharmonic = 0,
    List<double> partials = ToneSynth._marimba,
    bool wrap = false,
  }) {
    final count = (seconds * rate).round();
    if (count <= 0) {
      return;
    }
    final start = (at * rate).round();
    final weight = partials.fold<double>(0, (sum, value) => sum + value);
    final scale = weight == 0 ? 0.0 : gain / weight;

    var phase = 0.0;
    for (var index = 0; index < count; index++) {
      final target = start + index;
      if (target >= _buffer.length && !wrap) {
        break;
      }
      final time = index / rate;

      var frequency = toHz > 0 ? hz + (toHz - hz) * (index / count) : hz;
      if (vibratoHz > 0) {
        frequency *= 1 + vibratoDepth * math.sin(2 * math.pi * vibratoHz * time);
      }
      phase += 2 * math.pi * frequency / rate;

      var value = 0.0;
      for (var order = 0; order < partials.length; order++) {
        final amplitude = partials[order];
        if (amplitude == 0) {
          continue;
        }
        final harmonic = order + 1;
        // Real bars and bells are slightly sharp in their upper partials.
        final stretch = 1 + inharmonic * harmonic * harmonic;
        final partialDecay = decay / (1 + order * 1.7);
        value += amplitude *
            math.exp(-time / partialDecay) *
            math.sin(phase * harmonic * stretch);
      }

      _buffer[target % _buffer.length] +=
          value * scale * _shape(index, count, attack, seconds);
    }
  }

  /// Adds a band limited noise voice, used for water, weather and percussion.
  void noise({
    required double at,
    required double seconds,
    required double lowHz,
    required double highHz,
    double gain = 0.2,
    double decay = 0.2,
    double attack = 0.01,
    bool wrap = false,
  }) {
    final count = (seconds * rate).round();
    if (count <= 0) {
      return;
    }
    final start = (at * rate).round();
    final lowPass = _coefficient(highHz);
    final highPass = _coefficient(lowHz);
    var lowState = 0.0;
    var highState = 0.0;

    for (var index = 0; index < count; index++) {
      final target = start + index;
      if (target >= _buffer.length && !wrap) {
        break;
      }
      _noiseSeed = (1103515245 * _noiseSeed + 12345) & 0x7FFFFFFF;
      final white = (_noiseSeed / 0x3FFFFFFF) - 1;

      lowState += lowPass * (white - lowState);
      highState += highPass * (lowState - highState);
      final band = lowState - highState;

      final time = index / rate;
      _buffer[target % _buffer.length] += band *
          gain *
          math.exp(-time / decay) *
          _shape(index, count, attack, seconds);
    }
  }

  /// Attack ramp plus a short tail fade, so a voice never starts or stops on a
  /// non-zero sample. Abrupt edges are what made the old tones click.
  double _shape(int index, int count, double attack, double seconds) {
    final time = index / rate;
    var value = 1.0;
    if (attack > 0 && time < attack) {
      final ramp = time / attack;
      value *= ramp * ramp * (3 - 2 * ramp);
    }
    const tail = 0.012;
    final remaining = seconds - time;
    if (remaining < tail) {
      value *= (remaining / tail).clamp(0.0, 1.0);
    }
    return value;
  }

  double _coefficient(double cutoffHz) {
    final value = 2 * math.pi * cutoffHz / rate;
    return value / (value + 1);
  }

  /// Soft saturates the mix and converts it to a 16 bit PCM WAV.
  Uint8List render({double headroom = 1.0}) {
    final pcm = Int16List(_buffer.length);
    // One pole low pass takes the digital edge off the upper harmonics.
    final smoothing = _coefficient(9000);
    var previous = 0.0;

    for (var index = 0; index < _buffer.length; index++) {
      previous += smoothing * (_buffer[index] * headroom - previous);
      // x / sqrt(1 + x^2) is a gentle saturator: linear when quiet, and it
      // rounds off peaks instead of clipping them square.
      final saturated = previous / math.sqrt(1 + previous * previous);
      pcm[index] = (saturated * 32767).round().clamp(-32767, 32767);
    }
    return _wav(pcm, rate);
  }

  static Uint8List _wav(Int16List pcm, int rate) {
    final dataSize = pcm.length * 2;
    final bytes = ByteData(44 + dataSize);
    var offset = 0;

    void ascii(String value) {
      for (var index = 0; index < value.length; index++) {
        bytes.setUint8(offset++, value.codeUnitAt(index));
      }
    }

    void uint32(int value) {
      bytes.setUint32(offset, value, Endian.little);
      offset += 4;
    }

    void uint16(int value) {
      bytes.setUint16(offset, value, Endian.little);
      offset += 2;
    }

    ascii('RIFF');
    uint32(36 + dataSize);
    ascii('WAVE');
    ascii('fmt ');
    uint32(16);
    uint16(1);
    uint16(1);
    uint32(rate);
    uint32(rate * 2);
    uint16(2);
    uint16(16);
    ascii('data');
    uint32(dataSize);
    for (final sample in pcm) {
      bytes.setInt16(offset, sample, Endian.little);
      offset += 2;
    }
    return bytes.buffer.asUint8List();
  }
}
