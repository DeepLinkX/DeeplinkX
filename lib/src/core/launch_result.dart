import 'dart:async';

import 'package:deeplink_x/src/core/interfaces/interfaces.dart';

/// Routes to try after all native candidates have been exhausted.
enum DeeplinkFallback {
  /// Attempt native routes only.
  none,

  /// Open the candidate's web destination.
  webOnly,

  /// Try the candidate's stores in declaration order.
  storeOnly,

  /// Try stores before opening the web destination.
  storeThenWeb,
}

/// Outcome of one launch request.
sealed class DeeplinkLaunchResult {
  const DeeplinkLaunchResult();

  /// Whether the platform accepted a route.
  bool get succeeded => this is DeeplinkLaunchSucceeded;
}

/// The platform accepted a launch request.
final class DeeplinkLaunchSucceeded extends DeeplinkLaunchResult {
  /// Records the original candidate and whether its fallback was used.
  const DeeplinkLaunchSucceeded(this.selectedCandidate, {required this.route, this.usedFallback = false});

  /// The app or action from the caller's candidate list.
  final App selectedCandidate;

  /// The route accepted by the platform.
  final DeeplinkRoute route;

  /// True for an automatic store or web fallback.
  final bool usedFallback;
}

/// The launch request exhausted its eligible routes.
final class DeeplinkLaunchFailed extends DeeplinkLaunchResult {
  /// Records the highest-priority observed failure.
  const DeeplinkLaunchFailed(this.reason);

  /// Why all routes failed.
  final DeeplinkFailureReason reason;
}

/// Failure reasons in increasing priority.
enum DeeplinkFailureReason {
  /// No route could be attempted on this platform.
  noEligibleRoute,

  /// A platform declined a launch.
  launchRejected,

  /// A platform operation threw an exception.
  platformError,
}

/// A side-effect-free description of a possible launch.
enum DeeplinkRoute {
  /// Open the installed app.
  app,

  /// Launch an Android intent.
  intent,

  /// Open an app-specific link.
  appLink,

  /// Open a universal link.
  universalLink,

  /// Open a matching store.
  store,

  /// Open a web destination.
  web,
}

/// Redacted outcome of one attempted route.
typedef DeeplinkObservation = ({
  String operation,
  String? providerId,
  DeeplinkRoute route,
  bool accepted,
  DeeplinkAttemptOutcome outcome,
  bool usedFallback,
});

/// Receives metadata for a single route attempt. A call-level observer overrides the launcher default.
typedef DeeplinkObserver = FutureOr<void> Function(DeeplinkObservation event);

/// What happened when the platform was called.
enum DeeplinkAttemptOutcome {
  /// The host accepted the handoff.
  accepted,

  /// The host declined the handoff.
  rejected,

  /// The check or handoff raised an error.
  platformError,
}
