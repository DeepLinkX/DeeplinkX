import 'dart:async';

import 'package:deeplink_x/src/apps/app_stores/android_market.dart';
import 'package:deeplink_x/src/core/core.dart';
import 'package:deeplink_x/src/core/current_app_listing.dart';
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

  Iterable<_Route?> _explicitStores(List<StoreOpenAppPageAction> stores, DeeplinkFallback fallback) sync* {
    yield* _storeRoutes(stores);
    if (fallback != DeeplinkFallback.webOnly && fallback != DeeplinkFallback.storeThenWeb) {
      return;
    }
    for (final store in stores) {
      try {
        if (store is CurrentAppListing && store.platform == currentPlatform && store.store != null) {
          yield _Route.deferred(store, store, DeeplinkRoute.web, true);
        } else if (store.platform == currentPlatform && store is Fallbackable) {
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
        if (store.platform == currentPlatform) {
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

    if (target is CurrentAppListing) {
      yield _Route.deferred(candidate, target, DeeplinkRoute.store, usedFallback);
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
    Future<String?>? hostId;
    for (final pending in routes) {
      if (pending == null) {
        reason = DeeplinkFailureReason.platformError;
        continue;
      }
      var route = pending;
      var outcome = DeeplinkAttemptOutcome.rejected;
      try {
        final deferred = route.target;
        if (deferred is CurrentAppListing) {
          final id = await (hostId ??= Future.sync(_launcherUtil.currentApplicationId));
          if (id == null || id.trim().isEmpty) {
            continue;
          }
          final listing = deferred.resolve(id);
          if (route.kind == DeeplinkRoute.web) {
            final uri = (listing as Fallbackable).fallbackLink;
            route = _Route(
              candidate: route.candidate,
              kind: DeeplinkRoute.web,
              usedFallback: true,
              open: () => _launcherUtil.launchUrl(uri),
            );
          } else {
            route = _nativeRoutes(
              route.candidate,
              listing,
              asAction: true,
              store: true,
              usedFallback: route.usedFallback,
            ).first;
          }
        }
        final target = route.target;
        if (target != null) {
          final isInstalled = await installationChecks.putIfAbsent(target, () => _launcherUtil.isAppInstalled(target));
          if (!isInstalled) {
            continue;
          }
        }

        if (await route.open!()) {
          outcome = DeeplinkAttemptOutcome.accepted;
        } else if (reason == DeeplinkFailureReason.noEligibleRoute) {
          reason = DeeplinkFailureReason.launchRejected;
        }
      } on Object {
        reason = DeeplinkFailureReason.platformError;
        outcome = DeeplinkAttemptOutcome.platformError;
      }
      final attempted = route;
      final accepted = outcome == DeeplinkAttemptOutcome.accepted;
      final listener = observer ?? onAttempt;
      if (listener != null) {
        // Start synchronously and isolate both immediate and asynchronous errors.
        Future<void>.sync(
          () => listener((
            operation: operation,
            providerId: switch (attempted.candidate) {
              CatalogProvider(:final providerId) => providerId,
              _ => null,
            },
            route: attempted.kind,
            accepted: accepted,
            outcome: outcome,
            usedFallback: attempted.usedFallback,
          )),
        ).ignore();
      }
      if (accepted) {
        return DeeplinkLaunchSucceeded(
          attempted.candidate,
          route: attempted.kind,
          usedFallback: attempted.usedFallback,
        );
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

  const _Route.deferred(this.candidate, CurrentAppListing this.target, this.kind, this.usedFallback) : open = null;

  final App candidate;
  final App? target;
  final DeeplinkRoute kind;
  final bool usedFallback;
  final Future<bool> Function()? open;
}
