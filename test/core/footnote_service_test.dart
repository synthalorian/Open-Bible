import 'package:flutter_test/flutter_test.dart';
import 'package:open_bible/core/services/footnote_service.dart';

void main() {
  late FootnoteService service;

  setUpAll(() async {
    service = FootnoteService();
    await service.initialize();
  });

  test('resolves USFM codes and lowercase full book names', () {
    expect(service.getFootnotes('genesis', 1, 1), isNotEmpty);
    expect(service.getFootnotes('GEN', 1, 1), isNotEmpty);
    expect(service.getFootnotes('genesis', 1, 4), isEmpty);
    expect(service.getFootnotes('1samuel', 16, 7), isNotEmpty);
    expect(service.getFootnotes('1SA', 16, 7), isNotEmpty);
  });

  test('maps Song of Solomon to its stored SOS key', () {
    expect(service.getFootnotes('SNG', 2, 4), isNotEmpty);
    expect(service.getFootnotes('songofsolomon', 2, 4), isNotEmpty);
  });

  test('normalizes cross-reference and chapter lookups', () {
    expect(service.getCrossReferences('genesis', 1, 1), isNotEmpty);
    expect(service.getCrossReferences('GEN', 1, 1), isNotEmpty);
    expect(service.getCrossReferences('genesis', 1, 4), isEmpty);
    expect(service.getChapterFootnotes('genesis', 1), isNotEmpty);
  });
}
