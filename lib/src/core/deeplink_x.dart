import 'dart:async';

import 'package:deeplink_x/src/apps/app_stores/android_market.dart';
import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/utils/intent_validation.dart';
import 'package:deeplink_x/src/utils/launcher_util.dart';
import 'package:deeplink_x/src/utils/platform_util.dart';

/// Opens apps, actions and store listings using platform-aware routes.
class DeeplinkX {
  /// Creates a launcher. [onAttempt] receives route metadata without user input.
  DeeplinkX({
    LauncherUtil? launcherUtil,
    PlatformType? platformType,
    this.onAttempt,
  }) : currentPlatform = platformType ?? launcherUtil?.currentPlatform ?? PlatformUtil().getCurrentPlatform() {
    _launcherUtil = launcherUtil ?? LauncherUtil(currentPlatform);
  }

  late final LauncherUtil _launcherUtil;

  /// Platform used to choose native routes.
  final PlatformType currentPlatform;

  /// Optional observer for attempted routes. Exceptions in this callback are isolated.
  final DeeplinkObserver? onAttempt;

  /// Android intent operations exposed by DeeplinkX.
  late final AndroidIntents androidIntents = AndroidIntents(currentPlatform, launcher: _launcherUtil);

  /// Whether the platform reports [app] as installed and visible.
  Future<bool> isAppInstalled(App app) async {
    try {
      return await _launcherUtil.isAppInstalled(app);
    } on Object {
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
    final links = <Uri? Function()>[
      if (app case final Fallbackable fallback) () => fallback.fallbackLink,
      if (app is UniversalLinkAppAction) () => app.universalLink,
      if (app is AppLinkAppAction) () => app.appLink,
      if (app is IntentAppLinkAction && app is! AppLinkAppAction) () => app.appLink,
      if (app is! AppAction) () => app.website,
    ];
    for (final link in links) {
      try {
        final uri = link();
        if (uri != null && _isWebLink(uri)) {
          return uri;
        }
      } on Object {
        // A custom provider may still have a usable secondary link.
      }
    }
    return null;
  }

  bool _isWebLink(Uri uri) => uri.isScheme('https') && uri.host.isNotEmpty;

  /// Lists potential routes in execution order without calling platform services.
  List<DeeplinkRoute> preview(
    App candidate, {
    DeeplinkFallback fallback = DeeplinkFallback.webOnly,
  }) {
    final routes = _buildRoutes([candidate], asAction: candidate is AppAction, fallback: fallback);
    return routes.nonNulls.map((route) => route.kind).toList(growable: false);
  }

  /// Lists possible routes for ordered actions, including the native pass across all candidates.
  List<DeeplinkRoute> previewActions(
    List<AppAction> actions, {
    DeeplinkFallback fallback = DeeplinkFallback.webOnly,
  }) {
    final routes = _buildRoutes(actions, asAction: true, fallback: fallback);
    return routes.nonNulls.map((route) => route.kind).toList(growable: false);
  }

  /// Lists eligible routes for an explicit store redirect without querying the host.
  List<DeeplinkRoute> previewStores(
    List<StoreOpenAppPageAction> stores, {
    DeeplinkFallback fallback = DeeplinkFallback.none,
  }) => _explicitStores(stores, fallback).nonNulls.map((route) => route.kind).toList(growable: false);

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

  /// With web fallback enabled, tries compatible HTTPS listings after all native routes.
  /// Opens the first eligible store listing in [storeActions].
  /// An explicitly requested store is the primary destination in the result.
  Future<DeeplinkLaunchResult> redirectToStore({
    required List<StoreOpenAppPageAction> storeActions,
    DeeplinkFallback fallback = DeeplinkFallback.none,
    DeeplinkObserver? onAttempt,
  }) => _launchRoutes('redirectToStore', onAttempt, _explicitStores(storeActions, fallback));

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

  bool _eligibleStore(StoreOpenAppPageAction store) => store is MultiHostListing
      ? (store as MultiHostListing).listingHosts.contains(currentPlatform)
      : store.platform == currentPlatform;

  Iterable<_Route?> _explicitStores(List<StoreOpenAppPageAction> stores, DeeplinkFallback fallback) sync* {
    yield* _storeRoutes(stores);
    if (fallback != DeeplinkFallback.webOnly && fallback != DeeplinkFallback.storeThenWeb) {
      return;
    }
    for (final store in stores) {
      try {
        if (_eligibleStore(store) && store is Fallbackable) {
          final uri = (store as Fallbackable).fallbackLink;
          if (_isWebLink(uri)) {
            yield _Route(
              candidate: store,
              kind: DeeplinkRoute.web,
              usedFallback: true,
              open: () => _launcherUtil.launchUrl(uri),
            );
          }
        }
      } on Object {
        yield null;
      }
    }
  }

  // A null entry records a provider error for launch without advertising
  // an unusable route in previews. Continue with the remaining candidates.
  Iterable<_Route?> _storeRoutes(List<StoreOpenAppPageAction> stores, {App? candidate}) sync* {
    for (final store in stores) {
      try {
        if (_eligibleStore(store)) {
          yield* _nativeRoutes(candidate ?? store, store, asAction: true, store: true, usedFallback: candidate != null);
        }
      } on Object {
        yield null;
      }
    }
  }

  Iterable<_Route?> _buildRoutes(
    List<App> candidates, {
    required bool asAction,
    required DeeplinkFallback fallback,
  }) sync* {
    for (final app in candidates) {
      try {
        if (app.supportedPlatforms.contains(currentPlatform)) {
          yield* _nativeRoutes(app, app, asAction: asAction);
        }
      } on Object {
        yield null;
      }
    }

    // Try every native candidate before considering its store or web fallback.
    final tryStore = fallback == DeeplinkFallback.storeOnly || fallback == DeeplinkFallback.storeThenWeb;
    final tryWeb = fallback == DeeplinkFallback.webOnly || fallback == DeeplinkFallback.storeThenWeb;
    for (final app in candidates) {
      if (tryStore && app is DownloadableApp) {
        try {
          yield* _storeRoutes(app.storeActions, candidate: app);
        } on Object {
          yield null;
        }
      }
      if (tryWeb && (!asAction || app is Fallbackable)) {
        try {
          final uri = asAction ? (app as Fallbackable).fallbackLink : app.website;
          if (_isWebLink(uri)) {
            yield _Route(
              candidate: app,
              kind: DeeplinkRoute.web,
              usedFallback: true,
              open: () => _launcherUtil.launchUrl(uri),
            );
          }
        } on Object {
          yield null;
        }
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

    Iterable<_Route> links(DeeplinkRoute kind, Uri? uri) sync* {
      if (uri == null || !uri.hasScheme) {
        return;
      }
      if (uri.isScheme('http') || uri.isScheme('https')) {
        if (uri.host.isEmpty || (currentPlatform != PlatformType.android && currentPlatform != PlatformType.ios)) {
          return;
        }
        final package = currentPlatform == PlatformType.android ? target.androidPackageName : null;
        if (currentPlatform == PlatformType.android && (package == null || package.trim().isEmpty)) {
          return;
        }
        yield route(kind, () => _launcherUtil.launchNativeUrl(uri, packageName: package));
      } else if (kind == DeeplinkRoute.appLink) {
        yield route(kind, () => _launcherUtil.launchUrl(uri));
      }
    }

    if (!asAction && target is StoreHome && currentPlatform == PlatformType.ios) {
      // Only a native association may satisfy this pass. Browser fallback stays separate.
      yield _Route(
        candidate: candidate,
        kind: DeeplinkRoute.universalLink,
        usedFallback: usedFallback,
        open: () => _launcherUtil.launchNativeUrl(target.website),
      );
      return;
    }
    if (!asAction &&
        target is StoreHome &&
        const {PlatformType.macos, PlatformType.linux, PlatformType.windows}.contains(currentPlatform)) {
      // A scheme handler may exist even when bundle discovery is unavailable.
      yield _Route(
        candidate: candidate,
        kind: DeeplinkRoute.appLink,
        usedFallback: usedFallback,
        open: () => _launcherUtil.launchUrl(Uri(scheme: target.customScheme, host: '')),
      );
      return;
    }
    if (asAction && target is ProviderDestination) {
      final uri = target.nativeLinks[currentPlatform];
      if (uri == null) {
        return;
      }
      final https = uri.isScheme('https');
      final package = currentPlatform == PlatformType.android ? target.androidPackageName : null;
      yield _Route(
        candidate: candidate,
        kind: store
            ? DeeplinkRoute.store
            : https
            ? DeeplinkRoute.universalLink
            : DeeplinkRoute.appLink,
        usedFallback: usedFallback,
        open: () {
          if (https) {
            return _launcherUtil.launchNativeUrl(uri, packageName: package);
          }
          if (package != null) {
            return _launcherUtil.launchIntent(
              AndroidIntentOption(action: 'android.intent.action.VIEW', package: package, data: uri.toString()),
            );
          }
          return _launcherUtil.launchUrl(uri);
        },
      );
      return;
    }
    if (target is AndroidMarket) {
      yield _Route(
        candidate: candidate,
        kind: store ? DeeplinkRoute.store : DeeplinkRoute.intent,
        usedFallback: usedFallback,
        open: () => _launcherUtil.launchIntent(target.intent),
      );
      return;
    }
    if (!asAction) {
      yield route(DeeplinkRoute.app, () => _launcherUtil.launchApp(target));
      return;
    }
    if (target is IntentAppLinkAction) {
      if (currentPlatform == PlatformType.android) {
        final options = target.androidIntentOptions;
        if (!isValidIntent(options)) {
          return;
        }
        yield route(DeeplinkRoute.intent, () => _launcherUtil.launchIntent(options));
        if (options.package != null || options.componentName != null) {
          return;
        }
      }
      yield* links(DeeplinkRoute.appLink, target.appLink);
    } else if (target is AppLinkAppAction) {
      yield* links(DeeplinkRoute.appLink, target.appLink);
    }
    if (target is UniversalLinkAppAction) {
      yield* links(DeeplinkRoute.universalLink, target.universalLink);
    }
  }

  Future<DeeplinkLaunchResult> _launchRoutes(
    String operation,
    DeeplinkObserver? observer,
    Iterable<_Route?> routes,
  ) async {
    var reason = DeeplinkFailureReason.noEligibleRoute;
    final installationChecks = Map<App, Future<bool>>.identity();
    for (final route in routes) {
      if (route == null) {
        reason = DeeplinkFailureReason.platformError;
        continue;
      }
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
        // Start synchronously and isolate both immediate and asynchronous errors.
        Future<void>.sync(
          () => listener((
            operation: operation,
            providerId: switch (route.candidate) {
              CatalogProvider(:final providerId) => providerId,
              _ => null,
            },
            route: route.kind,
            accepted: accepted,
            outcome: outcome,
            usedFallback: route.usedFallback,
          )),
        ).ignore();
      }
      if (accepted) {
        return DeeplinkLaunchSucceeded(route.candidate, route: route.kind, usedFallback: route.usedFallback);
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
