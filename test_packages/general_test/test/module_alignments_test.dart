import 'package:general_test/ui/ui.ui.dart';
import 'package:test/test.dart';

import 'values.dart';

void main() {
  test('Module: alignments (light)', () {
    final ui = UI.light;

    expect(ui.alignments.lorem.ipsum, testAlignment02);
    expect(ui.alignments.lorem.sed, testAlignment03);
    expect(ui.alignments.tempor, testAlignment05);
    expect(ui.alignments.ut, testAlignment06);
  });

  test('Module: alignments (dark)', () {
    final ui = UI.dark;

    expect(ui.alignments.lorem.ipsum, testAlignment01);
    expect(ui.alignments.lorem.sed, testAlignment03);
    expect(ui.alignments.tempor, testAlignment04);
    expect(ui.alignments.ut, testAlignment06);
  });
}
