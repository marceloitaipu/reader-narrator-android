import 'package:flutter_test/flutter_test.dart';
import 'package:reader_narrator_android/core/errors/result.dart';

void main() {
  group('Result', () {
    test('Success holds data', () {
      const result = Result<String>.success('test data');
      
      expect(result.isSuccess, true);
      expect(result.isFailure, false);
      expect(result.dataOrNull, 'test data');
      expect(result.errorOrNull, null);
    });

    test('Failure holds error message', () {
      const result = Result<String>.failure('error message');
      
      expect(result.isSuccess, false);
      expect(result.isFailure, true);
      expect(result.dataOrNull, null);
      expect(result.errorOrNull, 'error message');
    });

    test('getOrThrow returns data on Success', () {
      const result = Result<int>.success(42);
      
      expect(result.getOrThrow(), 42);
    });

    test('getOrThrow throws on Failure', () {
      const result = Result<int>.failure('error');
      
      expect(() => result.getOrThrow(), throwsException);
    });

    test('when maps Success correctly', () {
      const result = Result<String>.success('test');
      
      final mapped = result.when(
        success: (data) => 'Success: $data',
        failure: (msg, _) => 'Failure: $msg',
      );
      
      expect(mapped, 'Success: test');
    });

    test('when maps Failure correctly', () {
      const result = Result<String>.failure('error');
      
      final mapped = result.when(
        success: (data) => 'Success: $data',
        failure: (msg, _) => 'Failure: $msg',
      );
      
      expect(mapped, 'Failure: error');
    });
  });
}
