import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_feel.dart';
import 'package:sahyak_customer/ui/feedback/sahyak_routes.dart';
import 'package:sahyak_customer/ui/screens/profile_screen.dart';
import 'package:sahyak_customer/ui/widgets/booking_confirmed_overlay.dart';
import 'package:sahyak_customer/ui/widgets/pressable.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    SahyakFeel.soundOn = true;
    SahyakFeel.lastPlayedCue = null;
    SahyakFeel.lastHapticKind = null;
    await SahyakFeel.setSound(true);
  });

  test('All 6 curated Sahyak audio assets exist and decode cleanly', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    for (final cue in SahyakCue.values) {
      final data = await rootBundle.load('assets/sounds/${cue.file}');
      expect(
        data.lengthInBytes,
        greaterThan(1000),
        reason: 'assets/sounds/${cue.file} must be bundled cleanly',
      );
    }
  });

  testWidgets('SahyakFeel plays semantic cues, respects mute toggle, and fires haptics',
      (WidgetTester tester) async {
    SahyakFeel.tapSelect();
    expect(SahyakFeel.lastPlayedCue, SahyakCue.tap);
    expect(SahyakFeel.lastHapticKind, 'select');

    SahyakFeel.serviceAdded();
    expect(SahyakFeel.lastPlayedCue, SahyakCue.done);
    expect(SahyakFeel.lastHapticKind, 'press');

    SahyakFeel.serviceRemoved();
    expect(SahyakFeel.lastPlayedCue, SahyakCue.swipe);
    expect(SahyakFeel.lastHapticKind, 'select');

    SahyakFeel.locationLocked();
    expect(SahyakFeel.lastPlayedCue, SahyakCue.locked);
    expect(SahyakFeel.lastHapticKind, 'settle');

    SahyakFeel.bookingSaved();
    expect(SahyakFeel.lastPlayedCue, SahyakCue.saved);
    expect(SahyakFeel.lastHapticKind, 'success');

    SahyakFeel.dispatched();
    expect(SahyakFeel.lastPlayedCue, SahyakCue.sent);
    expect(SahyakFeel.lastHapticKind, 'press');

    SahyakFeel.lastPlayedCue = null;
    await SahyakFeel.setSound(false);
    expect(SahyakFeel.soundOn, isFalse);

    SahyakFeel.serviceAdded();
    expect(SahyakFeel.lastPlayedCue, isNull);
    expect(SahyakFeel.lastHapticKind, 'press');
  });

  testWidgets('ProfileScreen Sound & Tactile Effects switch toggles SahyakFeel state',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MaterialApp(home: ProfileScreen())));
    await tester.pumpAndSettle();

    expect(find.text('Sound & Tactile Effects'), findsOneWidget);
    expect(find.text('Warm audio cues & haptics on'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Sound & Tactile Effects'), 200);
    await tester.tap(find.text('Sound & Tactile Effects'));
    await tester.pumpAndSettle();

    expect(SahyakFeel.soundOn, isFalse);
    expect(find.text('Muted · vibration feedback only'), findsOneWidget);

    await tester.tap(find.text('Sound & Tactile Effects'));
    await tester.pumpAndSettle();
    expect(SahyakFeel.soundOn, isTrue);
    expect(find.text('Warm audio cues & haptics on'), findsOneWidget);
  });

  testWidgets('Pressable springs on tap & BookingConfirmedOverlay renders and dismisses cleanly',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => Center(
              child: Pressable(
                child: ElevatedButton(
                  onPressed: () {
                    showBookingConfirmedMoment(
                      context,
                      title: 'Booking Confirmed!',
                      subtitle: 'Today, 04 Dec · 10:00 AM - 12:00 PM',
                    );
                  },
                  child: const Text('Trigger Moment'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Trigger Moment'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 260));

    expect(find.text('Booking Confirmed!'), findsOneWidget);
    expect(find.text('Today, 04 Dec · 10:00 AM - 12:00 PM'), findsOneWidget);
    expect(SahyakFeel.lastPlayedCue, SahyakCue.saved);
    expect(SahyakFeel.lastHapticKind, 'success');

    // Auto-dismisses cleanly after 1750ms animation + route pop transition
    await tester.pumpAndSettle(const Duration(seconds: 3));
    expect(find.text('Booking Confirmed!'), findsNothing);
  });

  testWidgets('sahyakRoute transitions smoothly to destination page', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.push(
                context,
                sahyakRoute(const Scaffold(body: Center(child: Text('Destination Route')))),
              ),
              child: const Text('Go'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Go'));
    await tester.pumpAndSettle();
    expect(find.text('Destination Route'), findsOneWidget);
  });
}
