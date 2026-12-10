import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:open_bible/core/services/footnote_service.dart';
import 'package:open_bible/features/bible/presentation/widgets/footnote_bottom_sheet.dart';
import 'package:open_bible/features/bible/presentation/widgets/verse_display_widget.dart';

void main() {
  setUpAll(() async {
    await FootnoteService().initialize();
  });

  Future<void> pumpVerse(
    WidgetTester tester, {
    required int verseNumber,
    List<String> footnotes = const [],
  }) {
    return tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            body: VerseDisplayWidget(
              verseId: 'GEN 1:$verseNumber',
              verseNumber: verseNumber,
              verseText: 'Genesis 1:$verseNumber',
              bookId: 'GEN',
              chapter: 1,
              footnotes: footnotes,
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('shows View Footnotes for a verse with notes', (tester) async {
    await pumpVerse(tester, verseNumber: 1);

    expect(find.text('View Footnotes'), findsOneWidget);
  });

  testWidgets('hides View Footnotes and blocks empty sheets without notes',
      (tester) async {
    await pumpVerse(
      tester,
      verseNumber: 4,
      footnotes: const ['1. Stale passed-in note'],
    );

    expect(find.text('View Footnotes'), findsNothing);

    await tester.tap(find.text('4'));
    await tester.pumpAndSettle();

    expect(find.byType(FootnoteBottomSheet), findsNothing);
    expect(find.text('No footnotes available'), findsNothing);
  });

  testWidgets('long press still opens verse options without notes',
      (tester) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await pumpVerse(tester, verseNumber: 4);

    await tester.longPress(find.text('4'));
    await tester.pumpAndSettle();

    expect(find.text('Add Note'), findsOneWidget);
  });
}
