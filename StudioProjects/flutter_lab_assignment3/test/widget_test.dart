import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';

import 'package:flutter_lab_assignment3/main.dart'; // ✅ make sure this is importing YOUR main.dart
import 'package:flutter_lab_assignment3/data/services/api_service.dart';
import 'package:flutter_lab_assignment3/data/repositories/album_repository.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    final dio = Dio();
    final apiService = ApiService(dio);
    final albumRepository = AlbumRepository(apiService: apiService);

    // ✅ Pass albumRepository to MyApp
    await tester.pumpWidget(MyApp(albumRepository: albumRepository));

    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
