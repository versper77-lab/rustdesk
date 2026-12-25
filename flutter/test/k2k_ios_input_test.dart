import 'package:flutter_hbb/mobile/k2k_ios_input.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final filler = '1' * 1024;

  // Feeds field values 1 ms apart and returns the ones applied to the remote.
  Future<List<String>> applied(WidgetTester tester, List<String> values) async {
    final hold = K2kIosInputHold();
    final result = <String>[];
    var current = filler;
    void apply(String value) {
      current = value;
      result.add(value);
    }

    for (final value in values) {
      if (!hold.hold(current, value, () => apply(value))) apply(value);
      await tester.pump(const Duration(milliseconds: 1));
    }
    await tester.pump(K2kIosInputHold.delay);
    return result;
  }

  testWidgets('filler deleted and restored by the Hangul keyboard is not sent',
      (tester) async {
    expect(await applied(tester, ['1' * 1023, '$filler아']), ['$filler아']);
    expect(await applied(tester, ['$fillerㅇ', '', filler, '$filler아']),
        ['$fillerㅇ', '$filler아']);
  });

  testWidgets('a real backspace is still sent', (tester) async {
    expect(await applied(tester, ['1' * 1023]), ['1' * 1023]);
  });
}
