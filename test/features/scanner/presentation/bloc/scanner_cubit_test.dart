import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:water_app/core/errors/failures.dart';
import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/scanner/domain/entities/scan_result.dart';
import 'package:water_app/features/scanner/domain/repositories/scanner_repository.dart';
import 'package:water_app/features/scanner/presentation/bloc/scanner_cubit.dart';
import 'package:water_app/features/scanner/presentation/bloc/scanner_state.dart';

class MockScannerRepository extends Mock implements ScannerRepository {}

void main() {
  late MockScannerRepository mockRepository;
  late ScannerCubit cubit;

  setUp(() {
    mockRepository = MockScannerRepository();
    cubit = ScannerCubit(mockRepository);
  });

  tearDown(() {
    cubit.close();
  });

  group('ScannerCubit', () {
    test('initial state is ScannerState()', () {
      expect(cubit.state, equals(const ScannerState()));
    });

    blocTest<ScannerCubit, ScannerState>(
      'emits [capturing, processing, success] when captureAndSubmit succeeds',
      build: () {
        when(() => mockRepository.submitScan(any())).thenAnswer(
          (_) async => Success(
            ScanResult(
              meterId: 'METER-001-12345',
              currentReading: 1234.5,
              timestamp: DateTime.now(),
            ),
          ),
        );
        return cubit;
      },
      act: (cubit) => cubit.captureAndSubmit(),
      wait: const Duration(milliseconds: 500),
      expect: () => [
        isA<ScannerState>().having((s) => s.status, 'status', ScannerStatus.capturing),
        isA<ScannerState>().having((s) => s.status, 'status', ScannerStatus.processing),
        isA<ScannerState>()
            .having((s) => s.status, 'status', ScannerStatus.success)
            .having((s) => s.result?.meterId, 'meterId', 'METER-001-12345'),
      ],
    );

    blocTest<ScannerCubit, ScannerState>(
      'emits [capturing, processing, error] when captureAndSubmit fails',
      build: () {
        when(() => mockRepository.submitScan(any())).thenAnswer(
          (_) async => Error(ServerFailure('Scan failed')),
        );
        return cubit;
      },
      act: (cubit) => cubit.captureAndSubmit(),
      wait: const Duration(milliseconds: 500),
      expect: () => [
        isA<ScannerState>().having((s) => s.status, 'status', ScannerStatus.capturing),
        isA<ScannerState>().having((s) => s.status, 'status', ScannerStatus.processing),
        isA<ScannerState>()
            .having((s) => s.status, 'status', ScannerStatus.error)
            .having((s) => s.errorMessage, 'errorMessage', 'Scan failed'),
      ],
    );

    blocTest<ScannerCubit, ScannerState>(
      'emits [initial] when reset is called',
      build: () => cubit,
      seed: () => const ScannerState(
        status: ScannerStatus.success,
      ),
      act: (cubit) => cubit.reset(),
      expect: () => [const ScannerState()],
    );
  });
}
