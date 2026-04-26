import 'package:water_app/core/constants/app_strings.dart';
import 'package:water_app/core/errors/failures.dart';

/// Extension to map [Failure] types to user-friendly messages.
extension FailureMessage on Failure {
  String get userMessage => switch (this) {
        NetworkFailure() => AppStrings.errorNetwork,
        AuthFailure() => AppStrings.errorAuth,
        PaymentFailure() => AppStrings.errorPayment,
        ValidationFailure() => AppStrings.errorValidation,
        PermissionFailure() => AppStrings.errorPermission,
        NotFoundFailure() => AppStrings.errorNotFound,
        ServerFailure() => AppStrings.errorServer,
        CacheFailure() => AppStrings.errorGeneric,
        _ => AppStrings.errorGeneric,
      };
}
