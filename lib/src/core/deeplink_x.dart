import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/launcher_util.dart';
import 'package:deeplink_x/src/utils/platform_util.dart';

/// Opens apps, actions and store listings using platform-aware routes.
class DeeplinkX {
  /// Creates a launcher. [onAttempt] receives route metadata without user input.
  DeeplinkX({
    LauncherUtil? launcherUtil,
    PlatformType? platformType,
    this.onAttempt,
  }) : currentPlatform = platformType ?? PlatformUtil().getCurrentPlatform() {
    _launcherUtil = launcherUtil ?? LauncherUtil(currentPlatform);
  }

  late final LauncherUtil _launcherUtil;

  /// Platform used to choose native routes.
  final PlatformType currentPlatform;

  /// Optional observer for attempted routes. Exceptions in this callback are isolated.
  final DeeplinkObserver? onAttempt;

  /// Android intent operations exposed by DeeplinkX.
  late final AndroidIntents androidIntents = AndroidIntents(currentPlatform);

  /// Whether the platform reports [app] as installed and visible.
  Future<bool> isAppInstalled(App app) async {
    try {
      return await _launcherUtil.isAppInstalled(app);
    } on Exception {
      return false;
    }
  }

  /// Returns installed candidates in input order.
  Future<List<T>> filterInstalledApps<T extends App>(List<T> candidates) async {
    final installedApps = <T>[];
    for (final app in candidates) {
      if (await isAppInstalled(app)) {
        installedApps.add(app);
      }
    }
    return installedApps;
  }

  /// Returns the public web link without launching or checking installation.
  Uri? webLink(App app) {
    final links = <Uri>[
      if (app case Fallbackable(:final fallbackLink)) fallbackLink,
      if (app is UniversalLinkAppAction) app.universalLink,
      if (app is AppLinkAppAction) app.appLink,
      if (app case IntentAppLinkAction(appLink: final uri?)) uri,
      if (app is! AppAction) app.website,
    ];
    return links.where((uri) => uri.scheme == 'https' && uri.host.isNotEmpty).firstOrNull;
  }

  /// Lists potential routes in execution order without calling platform services.
  List<DeeplinkRoute> preview(
    App candidate, {
    DeeplinkFallback fallback = DeeplinkFallback.webOnly,
  }) {
    final routes = _buildRoutes([candidate], asAction: candidate is AppAction, fallback: fallback);
    return routes.map((route) => route.kind).toList(growable: false);
  }

  /// Lists possible routes for ordered actions, including the native pass across all candidates.
  List<DeeplinkRoute> previewActions(
    List<AppAction> actions, {
    DeeplinkFallback fallback = DeeplinkFallback.webOnly,
  }) {
    final routes = _buildRoutes(actions, asAction: true, fallback: fallback);
    return routes.map((route) => route.kind).toList(growable: false);
  }

  /// Lists eligible routes for an explicit store redirect without querying the host.
  List<DeeplinkRoute> previewStores(List<StoreOpenAppPageAction> stores) =>
      _storeRoutes(stores).map((route) => route.kind).toList(growable: false);

  /// Opens [app] on the current platform. If its native launch fails, tries the
  /// routes allowed by [fallback] and returns the first accepted handoff.
  Future<DeeplinkLaunchResult> launchApp(
    App app, {
    DeeplinkFallback fallback = DeeplinkFallback.webOnly,
    DeeplinkObserver? onAttempt,
  }) {
    final routes = _buildRoutes([app], asAction: false, fallback: fallback);
    return _launchRoutes('launchApp', onAttempt, routes);
  }

  /// Opens an action, preserving its destination when it has a web fallback.
  Future<DeeplinkLaunchResult> launchAction(
    AppAction action, {
    DeeplinkFallback fallback = DeeplinkFallback.webOnly,
    DeeplinkObserver? onAttempt,
  }) {
    final routes = _buildRoutes([action], asAction: true, fallback: fallback);
    return _launchRoutes('launchAction', onAttempt, routes);
  }

  /// Opens the first eligible store listing in [storeActions].
  /// An explicitly requested store is the primary destination in the result.
  Future<DeeplinkLaunchResult> redirectToStore({
    required List<StoreOpenAppPageAction> storeActions,
    DeeplinkObserver? onAttempt,
  }) => _launchRoutes('redirectToStore', onAttempt, _storeRoutes(storeActions));

  /// Launches the first available map view action from [actions], then tries [fallback] if needed.
  Future<DeeplinkLaunchResult> launchMapViewAction({
    required List<MapViewAction> actions,
    DeeplinkFallback fallback = DeeplinkFallback.webOnly,
    DeeplinkObserver? onAttempt,
  }) {
    final routes = _buildRoutes(actions, asAction: true, fallback: fallback);
    return _launchRoutes('launchMapViewAction', onAttempt, routes);
  }

  /// Launches the first available map search action from [actions], then tries [fallback] if needed.
  Future<DeeplinkLaunchResult> launchMapSearchAction({
    required List<MapSearchAction> actions,
    DeeplinkFallback fallback = DeeplinkFallback.webOnly,
    DeeplinkObserver? onAttempt,
  }) {
    final routes = _buildRoutes(actions, asAction: true, fallback: fallback);
    return _launchRoutes('launchMapSearchAction', onAttempt, routes);
  }

  /// Launches the first available map directions action from [actions], then tries [fallback] if needed.
  Future<DeeplinkLaunchResult> launchMapDirectionsAction({
    required List<MapDirectionsAction> actions,
    DeeplinkFallback fallback = DeeplinkFallback.webOnly,
    DeeplinkObserver? onAttempt,
  }) {
    final routes = _buildRoutes(actions, asAction: true, fallback: fallback);
    return _launchRoutes('launchMapDirectionsAction', onAttempt, routes);
  }

  /// Launches the first available coordinate directions action from [actions], then tries [fallback] if needed.
  Future<DeeplinkLaunchResult> launchMapDirectionsWithCoordsAction({
    required List<MapDirectionsWithCoordsAction> actions,
    DeeplinkFallback fallback = DeeplinkFallback.webOnly,
    DeeplinkObserver? onAttempt,
  }) {
    final routes = _buildRoutes(actions, asAction: true, fallback: fallback);
    return _launchRoutes('launchMapDirectionsWithCoordsAction', onAttempt, routes);
  }

  Iterable<_Route> _storeRoutes(List<StoreOpenAppPageAction> stores) sync* {
    for (final store in stores) {
      if (store.platform == currentPlatform) {
        yield* _nativeRoutes(store, store, asAction: true, store: true);
      }
    }
  }

  Iterable<_Route> _buildRoutes(
    List<App> candidates, {
    required bool asAction,
    required DeeplinkFallback fallback,
  }) sync* {
    for (final app in candidates) {
      if (app.supportedPlatforms.contains(currentPlatform)) {
        yield* _nativeRoutes(app, app, asAction: asAction);
      }
    }
    // Try every native candidate before considering its store or web fallback.
    final tryStore = fallback == DeeplinkFallback.storeOnly || fallback == DeeplinkFallback.storeThenWeb;
    final tryWeb = fallback == DeeplinkFallback.webOnly || fallback == DeeplinkFallback.storeThenWeb;
    for (final app in candidates) {
      if (tryStore && app is DownloadableApp) {
        for (final store in app.storeActions) {
          if (store.platform == currentPlatform) {
            yield* _nativeRoutes(app, store, asAction: true, store: true, usedFallback: true);
          }
        }
      }
      if (tryWeb && (!asAction || app is Fallbackable)) {
        yield _Route(
          candidate: app,
          kind: DeeplinkRoute.web,
          usedFallback: true,
          open: () => _launcherUtil.launchUrl(asAction ? (app as Fallbackable).fallbackLink : app.website),
        );
      }
    }
  }

  Iterable<_Route> _nativeRoutes(
    App candidate,
    App target, {
    required bool asAction,
    bool store = false,
    bool usedFallback = false,
  }) sync* {
    _Route route(DeeplinkRoute kind, Future<bool> Function() open) => _Route(
      candidate: candidate,
      target: target,
      kind: store ? DeeplinkRoute.store : kind,
      usedFallback: usedFallback,
      open: open,
    );

    if (!asAction) {
      yield route(DeeplinkRoute.app, () => _launcherUtil.launchApp(target));
      return;
    }
    if (target is IntentAppLinkAction) {
      if (currentPlatform == PlatformType.android) {
        final options = target.androidIntentOptions;
        yield route(DeeplinkRoute.intent, () => _launcherUtil.launchIntent(options));
        if (options.package != null || options.componentName != null) {
          return;
        }
      }
      if (target.appLink != null) {
        final uri = target.appLink!;
        yield route(DeeplinkRoute.appLink, () => _launcherUtil.launchUrl(uri));
      }
    } else if (target is AppLinkAppAction) {
      yield route(DeeplinkRoute.appLink, () => _launcherUtil.launchUrl(target.appLink));
    }
    if (target is UniversalLinkAppAction) {
      yield route(DeeplinkRoute.universalLink, () => _launcherUtil.launchUrl(target.universalLink));
    }
  }

  Future<DeeplinkLaunchResult> _launchRoutes(
    String operation,
    DeeplinkObserver? observer,
    Iterable<_Route> routes,
  ) async {
    var reason = DeeplinkFailureReason.noEligibleRoute;
    final installationChecks = Map<App, Future<bool>>.identity();
    for (final route in routes) {
      var outcome = DeeplinkAttemptOutcome.rejected;
      try {
        final target = route.target;
        if (target != null) {
          final isInstalled = await installationChecks.putIfAbsent(target, () => _launcherUtil.isAppInstalled(target));
          if (!isInstalled) {
            continue;
          }
        }

        if (await route.open()) {
          outcome = DeeplinkAttemptOutcome.accepted;
        } else if (reason == DeeplinkFailureReason.noEligibleRoute) {
          reason = DeeplinkFailureReason.launchRejected;
        }
      } on Object {
        reason = DeeplinkFailureReason.platformError;
        outcome = DeeplinkAttemptOutcome.platformError;
      }
      final accepted = outcome == DeeplinkAttemptOutcome.accepted;
      final listener = observer ?? onAttempt;
      if (listener != null) {
        try {
          listener((
            operation: operation,
            providerId: switch (route.candidate) {
              CatalogProvider(:final providerId) => providerId,
              _ => null,
            },
            route: route.kind,
            accepted: accepted,
            outcome: outcome,
            usedFallback: route.usedFallback,
          ));
        } on Object {
          // Observers cannot change the launch outcome.
        }
      }
      if (accepted) {
        return DeeplinkLaunchSucceeded(route.candidate, usedFallback: route.usedFallback);
      }
    }
    return DeeplinkLaunchFailed(reason);
  }
}

class _Route {
  const _Route({
    required this.candidate,
    required this.kind,
    required this.usedFallback,
    required this.open,
    this.target,
  });

  final App candidate;
  final App? target;
  final DeeplinkRoute kind;
  final bool usedFallback;
  final Future<bool> Function() open;
}
