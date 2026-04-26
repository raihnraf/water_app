import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:water_app/core/errors/failures.dart';
import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/support/domain/entities/support_category.dart';
import 'package:water_app/features/support/domain/entities/support_ticket.dart';
import 'package:water_app/features/support/domain/repositories/support_repository.dart';
import 'package:water_app/features/support/presentation/bloc/support_cubit.dart';
import 'package:water_app/features/support/presentation/bloc/support_state.dart';

class MockSupportRepository extends Mock implements SupportRepository {}

void main() {
  late MockSupportRepository repository;
  late SupportCubit cubit;

  final tCategory = SupportCategory(
    id: 'cat-1',
    label: 'Billing',
  );

  final tTicket = SupportTicket(
    id: 'tkt-1',
    title: 'Water leak',
    status: SupportTicketStatus.inProgress,
    updatedAt: DateTime(2026, 4, 12),
  );

  setUp(() {
    repository = MockSupportRepository();
    cubit = SupportCubit(repository);
  });

  group('SupportCubit', () {
    test('initial state is SupportState', () {
      expect(cubit.state, const SupportState());
    });

    blocTest<SupportCubit, SupportState>(
      'loadSupportData emits loading then success',
      build: () {
        when(() => repository.getCategories()).thenAnswer(
          (_) async => Success([tCategory]),
        );
        when(() => repository.getTickets()).thenAnswer(
          (_) async => Success([tTicket]),
        );
        return cubit;
      },
      act: (cubit) => cubit.loadSupportData(),
      expect: () => [
        const SupportState(status: SupportStatus.loading),
        SupportState(
          status: SupportStatus.success,
          categories: [tCategory],
          tickets: [tTicket],
        ),
      ],
    );

    blocTest<SupportCubit, SupportState>(
      'loadSupportData emits error when categories fail',
      build: () {
        when(() => repository.getCategories()).thenAnswer(
          (_) async => const Error(ServerFailure('Server error')),
        );
        when(() => repository.getTickets()).thenAnswer(
          (_) async => Success([tTicket]),
        );
        return cubit;
      },
      act: (cubit) => cubit.loadSupportData(),
      expect: () => [
        const SupportState(status: SupportStatus.loading),
        const SupportState(
          status: SupportStatus.error,
          errorMessage: 'Gagal memuat data bantuan',
        ),
      ],
    );

    blocTest<SupportCubit, SupportState>(
      'loadSupportData emits error when tickets fail',
      build: () {
        when(() => repository.getCategories()).thenAnswer(
          (_) async => Success([tCategory]),
        );
        when(() => repository.getTickets()).thenAnswer(
          (_) async => const Error(ServerFailure('Server error')),
        );
        return cubit;
      },
      act: (cubit) => cubit.loadSupportData(),
      expect: () => [
        const SupportState(status: SupportStatus.loading),
        const SupportState(
          status: SupportStatus.error,
          errorMessage: 'Gagal memuat data bantuan',
        ),
      ],
    );
  });
}
