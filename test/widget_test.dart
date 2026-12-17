import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'package:pertemuan_12/app_state.dart';
import 'package:pertemuan_12/main.dart';

class _FakeApplicationState extends ChangeNotifier implements ApplicationState {
  @override
  bool get loggedIn => false;

  @override
  bool get enableFreeSwag => false;

  @override
  String get eventDate => 'October 18, 2022';

  @override
  String get callToAction =>
      'Join us for a day full of Firebase Workshops and Pizza!';

  @override
  int get attendees => 0;

  @override
  Future<void> init() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  testWidgets('Basic rendering smoke test', (WidgetTester tester) async {
    GoogleFonts.config.allowRuntimeFetching = false;

    await tester.pumpWidget(
      ChangeNotifierProvider<ApplicationState>.value(
        value: _FakeApplicationState(),
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Firebase Meetup'), findsOneWidget);
    expect(find.text('RSVP'), findsOneWidget);
  });
}
