import 'package:flutter_test/flutter_test.dart';
import 'package:water_app/core/errors/failures.dart';
import 'package:water_app/core/utils/result.dart';

void main() {
  group('Result', () {
    test('Success holds correct data', () {
      const result = Success<String>('hello');
      expect(result.data, 'hello');
    });

    test('Error holds correct failure', () {
      const failure = ServerFailure('Server error');
      final result = Error<String>(failure);
      expect(result.failure, failure);
      expect(result.failure.message, 'Server error');
    });

    test('Success and Error are different types', () {
      const success = Success<int>(42);
      final error = Error<int>(const CacheFailure('Cache error'));

      expect(success is Success<int>, isTrue);
      expect(success is Error<int>, isFalse);
      expect(error is Error<int>, isTrue);
      expect(error is Success<int>, isFalse);
    });

    test('Switch pattern matching works correctly', () {
      const result = Success<String>('data');
      String? extracted;

      switch (result) {
        case Success<String>():
          extracted = result.data;
        case Error<String>():
          extracted = 'error';
      }

      expect(extracted, 'data');
    });

    test('Switch pattern matching handles Error', () {
      final result = Error<String>(const ServerFailure('fail'));
      String? extracted;

      switch (result) {
        case Success<String>():
          extracted = 'unexpected';
        case Error<String>():
          extracted = result.failure.message;
      }

      expect(extracted, 'fail');
    });
  });
}
