/// Centralized configuration for mock repository delays.
///
/// This allows consistent timing across all mock implementations
/// and enables fast mode for integration tests.
class MockConfig {
  MockConfig._();

  /// Standard delay for read operations (fetching data)
  static const Duration readDelay = Duration(milliseconds: 500);

  /// Standard delay for write operations (saving/submitting data)
  static const Duration writeDelay = Duration(milliseconds: 1000);

  /// Delay for authentication operations
  static const Duration authDelay = Duration(milliseconds: 800);

  /// Delay for payment operations (higher for realism)
  static const Duration paymentDelay = Duration(milliseconds: 1500);

  /// Fast mode for integration tests - set to true for fast test runs
  static bool fastMode = false;

  /// Get effective delay based on fast mode setting
  static Duration getEffectiveDelay(Duration normalDelay) {
    return fastMode ? Duration.zero : normalDelay;
  }
}
