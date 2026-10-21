import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:swap/domain/entities/post.dart';
import 'package:swap/main.dart';

void main() {
  test('have and need labels', () {
    final have = Post(
      id: '1',
      kind: PostKind.have,
      title: 'Ladder',
      latitude: 0,
      longitude: 0,
      authorName: 'Hassan',
      createdAt: DateTime.utc(2026, 9, 8),
    );
    expect(have.kindLabel, 'Have');
  });

  testWidgets('shows nearby posts', (tester) async {
    await tester.pumpWidget(const SwapApp());

    expect(find.text('Swap'), findsOneWidget);
    expect(find.text('Have: Ladder'), findsOneWidget);
    expect(find.text('Need: Drill'), findsOneWidget);
  });

  testWidgets('adds a post from the form', (tester) async {
    await tester.pumpWidget(const SwapApp());
    await tester.tap(find.byTooltip('New post'));
    await tester.pumpAndSettle();

    final fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Hammer');
    await tester.enterText(fields.at(2), 'Amina');
    await tester.tap(find.text('Post'));
    await tester.pumpAndSettle();

    expect(find.text('Have: Hammer'), findsOneWidget);
    expect(find.text('Amina'), findsOneWidget);
  });

  testWidgets('filters have and need posts', (tester) async {
    await tester.pumpWidget(const SwapApp());

    await tester.tap(find.widgetWithText(FilterChip, 'Have'));
    await tester.pumpAndSettle();
    expect(find.text('Have: Ladder'), findsOneWidget);
    expect(find.text('Need: Drill'), findsNothing);

    await tester.tap(find.widgetWithText(FilterChip, 'Need'));
    await tester.pumpAndSettle();
    expect(find.text('Need: Drill'), findsOneWidget);
    expect(find.text('Have: Ladder'), findsNothing);
  });

  testWidgets('opens post detail', (tester) async {
    await tester.pumpWidget(const SwapApp());

    await tester.tap(find.text('Have: Ladder'));
    await tester.pumpAndSettle();

    expect(find.text('Message neighbour'), findsOneWidget);
    expect(find.text('Hassan'), findsOneWidget);
    expect(find.textContaining('31.5204'), findsOneWidget);
  });
}
