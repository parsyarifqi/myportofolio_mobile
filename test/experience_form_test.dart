import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/screens/experience_form.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/date_field.dart';
import 'package:provider/provider.dart';

void main() {
  test('Logout revokes the current token and clears the session', () async {
    final api = ApiClient(
      client: MockClient((request) async {
        expect(request.url.path, '/api/v1/auth/logout/');
        expect(request.headers['authorization'], 'Token active-token');
        return http.Response('', 204);
      }),
    );
    final auth = AuthState(api, initialToken: 'active-token');
    addTearDown(auth.dispose);

    await auth.logout();

    expect(auth.isLoggedIn, isFalse);
  });

  testWidgets('Expired session clears, then login allows retry and refresh', (
    tester,
  ) async {
    Map<String, dynamic>? savedExperience;
    var loginCount = 0;
    var logoutCount = 0;
    final api = ApiClient(
      client: MockClient((request) async {
        switch (request.url.path) {
          case '/api/v1/auth/token/':
            loginCount++;
            return http.Response(
              jsonEncode({'token': 'token-$loginCount'}),
              200,
            );
          case '/api/v1/auth/logout/':
            logoutCount++;
            return http.Response('{}', 401);
          case '/api/v1/experiences/':
            if (request.method == 'GET') {
              return http.Response(jsonEncode([savedExperience]), 200);
            }
            if (request.headers['authorization'] == 'Token token-1') {
              return http.Response('{}', 401);
            }
            expect(request.headers['authorization'], 'Token token-2');
            savedExperience = jsonDecode(request.body) as Map<String, dynamic>;
            return http.Response(jsonEncode(savedExperience), 201);
          default:
            throw StateError('Unexpected request: ${request.url}');
        }
      }),
    );
    final auth = AuthState(api);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider.value(value: api),
          ChangeNotifierProvider.value(value: auth),
        ],
        child: const MaterialApp(home: ExperienceFormPage()),
      ),
    );

    Future<void> tap(Finder finder) async {
      await tester.ensureVisible(finder);
      await tester.pumpAndSettle();
      expect(finder.hitTestable(), findsOneWidget);
      await tester.tap(finder);
      await tester.pumpAndSettle();
    }

    Future<void> login() async {
      await tester.enterText(find.byType(TextFormField).at(0), 'editor');
      await tester.enterText(find.byType(TextFormField).at(1), 'password');
      await tap(find.widgetWithText(ElevatedButton, 'Login'));
    }

    await tester.enterText(find.byType(TextFormField).at(0), 'Volunteer work');
    await tester.enterText(find.byType(TextFormField).at(1), 'Description');
    tester
        .widget<DateField>(find.byType(DateField).first)
        .onPicked(DateTime(2026, 11, 30));
    await tap(find.byType(SwitchListTile));
    final save = find.widgetWithText(ElevatedButton, 'Save');
    await tap(save);
    await login();

    expect(auth.isLoggedIn, isFalse);
    expect(logoutCount, 1);
    expect(find.text('Sesi berakhir, silakan login lagi.'), findsOneWidget);
    await login();
    expect(auth.token, 'token-2');
    expect(find.text('Sesi berakhir, silakan login lagi.'), findsNothing);
    await tap(save);
    expect(savedExperience, isNotNull, reason: 'Retry should POST to the API');
    expect(find.text('Pengalaman berhasil ditambahkan!'), findsOneWidget);
    await tap(find.widgetWithText(TextButton, 'OK'));

    expect(find.text('Volunteer work'), findsOneWidget);
    expect(savedExperience?['started_at'], '2026-11-30T00:00:00.000Z');
    expect(savedExperience?['ended_at'], isNull);
    expect(savedExperience?['thumbnail'], isNull);
  });
}
