import 'package:deeplink_x/src/core/enums/platform_type.dart';
import 'package:deeplink_x/src/core/models/coordinate.dart';
import 'package:deeplink_x/src/utils/intent_validation.dart';
import 'package:deeplink_x/src/utils/launcher_util.dart';
import 'package:deeplink_x_platform_interface/deeplink_x_platform_interface.dart';
import 'package:flutter/services.dart';

/// Result of an Android intent operation, including queries.
sealed class AndroidIntentResult<T> {
  const AndroidIntentResult();
}

/// The platform completed the operation.
final class AndroidIntentSucceeded<T> extends AndroidIntentResult<T> {
  /// Creates a result with the platform's value.
  const AndroidIntentSucceeded(this.value);

  /// Query result, or void for a command.
  final T value;
}

/// The operation could not be completed.
final class AndroidIntentFailed<T> extends AndroidIntentResult<T> {
  /// Creates a failure with a stable reason.
  const AndroidIntentFailed(this.reason);

  /// Reason for failure.
  final AndroidIntentFailure reason;
}

/// Stable intent failure categories.
enum AndroidIntentFailure {
  /// Requires an Android host.
  unsupportedPlatform,

  /// Invalid intent or URI.
  invalidInput,

  /// No activity handles the request.
  noHandler,

  /// The host reported another error.
  platformError,
}

/// Android activities, broadcasts and services through DeeplinkX.
class AndroidIntents {
  /// Creates an intent facade for [platform].
  const AndroidIntents(this.platform, {this._launcher});

  final LauncherUtil? _launcher;

  LauncherUtilPlatform get _adapter => _launcher?.intentPlatform ?? LauncherUtilPlatform.instance;

  /// Platform of the owning launcher.
  final PlatformType platform;

  Future<AndroidIntentResult<T>> _run<T>(
    Future<T> Function() operation, {
    AndroidIntentOption? options,
    bool valid = true,
  }) async {
    if (platform != PlatformType.android) {
      return const AndroidIntentFailed(AndroidIntentFailure.unsupportedPlatform);
    }
    if (!valid || (options != null && !isValidIntent(options))) {
      return const AndroidIntentFailed(AndroidIntentFailure.invalidInput);
    }
    try {
      return AndroidIntentSucceeded(await operation());
    } on PlatformException catch (error) {
      final reason = switch (error.code) {
        'invalid_input' || 'parse_error' => AndroidIntentFailure.invalidInput,
        'no_handler' || 'ACTIVITY_NOT_FOUND' => AndroidIntentFailure.noHandler,
        _ when error.message?.contains('No Activity found') == true => AndroidIntentFailure.noHandler,
        _ => AndroidIntentFailure.platformError,
      };
      return AndroidIntentFailed(reason);
    } on Exception {
      return const AndroidIntentFailed(AndroidIntentFailure.platformError);
      // ignore: avoid_catching_errors
    } on ArgumentError {
      return const AndroidIntentFailed(AndroidIntentFailure.invalidInput);
      // ignore: avoid_catching_errors
    } on UnsupportedError {
      // The platform implementation does not provide this operation.
      return const AndroidIntentFailed(AndroidIntentFailure.unsupportedPlatform);
    }
  }

  /// Open an Android map pin with an optional label.
  Future<AndroidIntentResult<void>> viewMap({required Coordinate coordinate, String? label}) {
    final lat = coordinate.latitude;
    final lng = coordinate.longitude;
    if (!lat.isFinite ||
        !lng.isFinite ||
        lat.abs() > 90 ||
        lng.abs() > 180 ||
        (label != null && label.trim().isEmpty)) {
      return Future.value(const AndroidIntentFailed(AndroidIntentFailure.invalidInput));
    }
    final point = coordinate.toString();
    final encoded = label == null ? '' : Uri.encodeQueryComponent(label).replaceAll('(', '%28').replaceAll(')', '%29');
    final data = label == null ? 'geo:$point' : 'geo:0,0?q=$point($encoded)';
    return launch(AndroidIntentOption(action: 'android.intent.action.VIEW', data: data));
  }

  /// Search with the Android system map handler.
  Future<AndroidIntentResult<void>> searchMap({required String query}) {
    if (query.trim().isEmpty) {
      return Future.value(const AndroidIntentFailed(AndroidIntentFailure.invalidInput));
    }
    final encoded = Uri.encodeQueryComponent(query);
    return launch(AndroidIntentOption(action: 'android.intent.action.VIEW', data: 'geo:0,0?q=$encoded'));
  }

  /// Starts an activity with the specified intent.
  Future<AndroidIntentResult<void>> launch(AndroidIntentOption options) =>
      _run(() => _adapter.launchIntent(options), options: options);

  /// Shows Android's activity chooser.
  Future<AndroidIntentResult<void>> launchChooser(AndroidIntentOption options, {required String title}) => _run(
    () => _adapter.launchChooser(options, title),
    options: options,
    valid: title.trim().isNotEmpty,
  );

  /// Checks whether a visible activity can handle the intent.
  Future<AndroidIntentResult<bool>> canResolveActivity(AndroidIntentOption options) => _run(
    () async => await _adapter.canResolveActivity(options) ?? (throw PlatformException(code: 'empty_response')),
    options: options,
  );

  /// Returns the visible activity that would handle the intent.
  Future<AndroidIntentResult<AndroidResolvedActivity>> getResolvedActivity(AndroidIntentOption options) => _run(
    () async => await _adapter.getResolvedActivity(options) ?? (throw PlatformException(code: 'no_handler')),
    options: options,
  );

  /// Parses an intent URI and starts the resulting activity.
  Future<AndroidIntentResult<void>> parseAndLaunch(String uri) =>
      _run(() => _adapter.parseAndLaunch(uri), valid: Uri.tryParse(uri)?.hasScheme ?? false);

  /// Sends an Android broadcast.
  Future<AndroidIntentResult<void>> sendBroadcast(AndroidIntentOption options) =>
      _run(() => _adapter.sendBroadcast(options), options: options);

  /// Starts an Android service.
  Future<AndroidIntentResult<void>> sendService(AndroidIntentOption options) =>
      _run(() => _adapter.sendService(options), options: options, valid: options.package != null);
}
