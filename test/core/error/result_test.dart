import 'package:flutter_test/flutter_test.dart';
import 'package:questingr/core/error/result.dart';

void main() {
  group('Result', () {
    const ok = Ok<int>(42);
    const err = Err<int>(NotFoundError('missing'));

    test('Ok exposes its value and folds through the success callback', () {
      expect(ok.isOk, isTrue);
      expect(ok.isErr, isFalse);
      expect(ok.valueOrNull, 42);
      expect(ok.errorOrNull, isNull);
      expect(
        ok.fold<String>(
          (value) => 'value: $value',
          (error) => 'error: ${error.message}',
        ),
        'value: 42',
      );
    });

    test('Err exposes its error and folds through the error callback', () {
      expect(err.isOk, isFalse);
      expect(err.isErr, isTrue);
      expect(err.valueOrNull, isNull);
      expect(err.errorOrNull, isA<NotFoundError>());
      expect(err.errorOrNull?.message, 'missing');
      expect(
        err.fold<String>(
          (value) => 'value: $value',
          (error) => 'error: ${error.message}',
        ),
        'error: missing',
      );
    });
  });
}
