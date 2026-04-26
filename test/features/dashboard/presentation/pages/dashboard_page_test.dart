import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:water_app/features/dashboard/presentation/bloc/dashboard_cubit.dart';
import 'package:water_app/features/dashboard/presentation/bloc/dashboard_state.dart';
import 'package:water_app/features/dashboard/presentation/pages/dashboard_page.dart';

class MockDashboardCubit extends MockCubit<DashboardState>
    implements DashboardCubit {}

void main() {
  late MockDashboardCubit mockCubit;

  setUp(() {
    mockCubit = MockDashboardCubit();
  });

  Widget createWidgetUnderTest() {
    return MaterialApp(
      home: BlocProvider<DashboardCubit>.value(
        value: mockCubit,
        child: const DashboardPage(),
      ),
    );
  }

  group('DashboardPage', () {
    testWidgets('shows loading indicator when state is initial/loading',
        (tester) async {
      when(() => mockCubit.state).thenReturn(const DashboardState(isLoading: true));
      when(() => mockCubit.stream).thenAnswer(
        (_) => Stream.value(const DashboardState(isLoading: true)),
      );

      await tester.pumpWidget(createWidgetUnderTest());

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('shows dashboard content when state is loaded',
        (tester) async {
      const loadedState = DashboardState(
        isLoading: false,
      );

      when(() => mockCubit.state).thenReturn(loadedState);
      when(() => mockCubit.stream).thenAnswer(
        (_) => Stream.value(loadedState),
      );

      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pumpAndSettle();

      expect(find.text('Pemakaian Air'), findsOneWidget);
      expect(find.text('Total Pemakaian'), findsOneWidget);
    });

    testWidgets('shows error view when state has error', (tester) async {
      const errorState = DashboardState(
        isLoading: false,
        errorMessage: 'Failed to load dashboard',
      );

      when(() => mockCubit.state).thenReturn(errorState);
      when(() => mockCubit.stream).thenAnswer(
        (_) => Stream.value(errorState),
      );

      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pumpAndSettle();

      expect(find.text('Gagal memuat data'), findsOneWidget);
    });
  });
}
