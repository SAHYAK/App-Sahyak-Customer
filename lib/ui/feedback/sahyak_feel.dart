import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Soft, warm audio cues matching KrishiYug's acoustic palette so actions feel alive
/// without sounding harsh or alarming indoors.
enum SahyakCue {
  tap('tap.mp3', 0.45),
  locked('location_locked.mp3', 0.60),
  saved('saved.mp3', 0.75),
  done('done.mp3', 0.60),
  sent('sent.mp3', 0.45),
  swipe('swipe.mp3', 0.55);

  const SahyakCue(this.file, this.volume);
  final String file;
  final double volume;
}

/// Centralized tactile + sound engine for App-Sahyak-Customer.
class SahyakFeel {
  SahyakFeel._();

  static const String _prefKey = 'sahyak_sound_on';
  static const MethodChannel _haptics = MethodChannel('in.sahyak/haptics');
  static final Map<SahyakCue, AudioPlayer> _players = {};

  static final ValueNotifier<bool> soundNotifier = ValueNotifier<bool>(true);
  static SahyakCue? lastPlayedCue;
  static String? lastHapticKind;

  static bool get soundOn => soundNotifier.value;
  static set soundOn(bool value) => soundNotifier.value = value;

  static bool get _isTestEnv =>
      WidgetsBinding.instance.runtimeType.toString().contains('TestWidgets');
  static bool get _isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  static Future<void> init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      soundNotifier.value = prefs.getBool(_prefKey) ?? true;
    } catch (_) {}
    if (_isTestEnv) return;
    try {
      await AudioPlayer.global.setAudioContext(
        AudioContextConfig(
          focus: AudioContextConfigFocus.mixWithOthers,
        ).build(),
      );
    } catch (e) {
      debugPrint('SahyakFeel init audio context: $e');
    }
  }

  static Future<void> setSound(bool on) async {
    soundNotifier.value = on;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_prefKey, on);
    } catch (_) {}
  }

  static Future<void> play(SahyakCue cue) async {
    if (!soundOn) return;
    lastPlayedCue = cue;
    if (_isTestEnv) return;
    try {
      final player = _players[cue] ??=
          AudioPlayer()..setPlayerMode(PlayerMode.lowLatency);
      await player.stop();
      await player.play(AssetSource('sounds/${cue.file}'), volume: cue.volume);
    } catch (e) {
      debugPrint('SahyakFeel sound ${cue.name}: $e');
    }
  }

  static Future<void> _buzz(
    int ms,
    int amp,
    Future<void> Function() fallback,
  ) async {
    if (_isAndroid && !_isTestEnv) {
      try {
        await _haptics.invokeMethod('vibrate', {
          'duration': ms,
          'amplitude': amp,
        });
        return;
      } catch (_) {}
    }
    try {
      await fallback();
    } catch (_) {}
  }

  static Future<void> _pattern(
    List<int> timings,
    List<int> amps,
    Future<void> Function() fallback,
  ) async {
    if (_isAndroid && !_isTestEnv) {
      try {
        await _haptics.invokeMethod('pattern', {
          'timings': timings,
          'amplitudes': amps,
        });
        return;
      } catch (_) {}
    }
    try {
      await fallback();
    } catch (_) {}
  }

  static void select() {
    lastHapticKind = 'select';
    _buzz(40, 200, HapticFeedback.selectionClick);
  }

  static void press() {
    lastHapticKind = 'press';
    _buzz(50, 255, HapticFeedback.lightImpact);
  }

  static void settle() {
    lastHapticKind = 'settle';
    _buzz(75, 255, HapticFeedback.mediumImpact);
  }

  static void success() {
    lastHapticKind = 'success';
    _pattern(const [0, 50, 40, 75], const [0, 255, 0, 255], () async {
      await HapticFeedback.heavyImpact();
      await HapticFeedback.mediumImpact();
    });
  }

  static void warn() {
    lastHapticKind = 'warn';
    _buzz(120, 255, HapticFeedback.vibrate);
  }

  static void tapSelect() {
    select();
    play(SahyakCue.tap);
  }

  static void serviceAdded() {
    press();
    play(SahyakCue.done);
  }

  static void serviceRemoved() {
    select();
    play(SahyakCue.swipe);
  }

  static void locationLocked() {
    settle();
    play(SahyakCue.locked);
  }

  static void bookingSaved() {
    success();
    play(SahyakCue.saved);
  }

  static void dispatched() {
    press();
    play(SahyakCue.sent);
  }
}
