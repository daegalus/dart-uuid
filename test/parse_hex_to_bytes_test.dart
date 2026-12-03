import 'package:test/test.dart';
import 'package:uuid/parsing.dart';

void main() {
  group('UuidParsing.parseHexToBytes', () {
    test('parses valid hex, with optional 0x prefix and mixed case', () {
      expect(UuidParsing.parseHexToBytes('00ff10'), [0x00, 0xff, 0x10]);
      expect(UuidParsing.parseHexToBytes('0xABcd'), [0xab, 0xcd]);
      expect(UuidParsing.parseHexToBytes(''), isEmpty);
    });

    test('rejects signs and whitespace instead of silently accepting them', () {
      for (final bad in ['-1', '+f', ' f', 'f ', '0x-1', '1-', 'zz']) {
        expect(() => UuidParsing.parseHexToBytes(bad),
            throwsA(isA<FormatException>()),
            reason: bad);
      }
    });

    test('rejects odd-length input', () {
      expect(() => UuidParsing.parseHexToBytes('abc'),
          throwsA(isA<ArgumentError>()));
    });
  });
}
