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
}
