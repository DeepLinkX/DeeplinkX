import 'dart:async';

import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/theme/app_theme.dart';
import 'package:deeplink_x_example/use_cases/use_case_support.dart';
import 'package:deeplink_x_example/widgets/blocks.dart';
import 'package:deeplink_x_example/widgets/buttons.dart';
import 'package:deeplink_x_example/widgets/screen_header.dart';
import 'package:material_ui/material_ui.dart';

/// Preset actions available in the fallback playground.
enum FallbackPreset {
  /// Telegram public profile action.
  telegram('Telegram profile'),

  /// Instagram public profile action.
  instagram('Instagram profile'),

  /// Google Maps coordinate action.
  googleMaps('Google Maps location'),

  /// Facebook public page action.
  facebook('Facebook page');

  const FallbackPreset(this.label);

  /// User-facing label.
  final String label;
}

/// Fallback policies demonstrated by the playground.
enum FallbackPolicy {
  /// Attempt only the native action.
  disabled('Disabled'),

  /// Fall back directly to the action's website.
  web('Web'),

  /// Try a matching store.
  store('Store only'),

  /// Try the store before the action's website.
  storeThenWeb('Store then web');

  const FallbackPolicy(this.label);

  /// User-facing label.
  final String label;
}

/// Demonstrates the observable effect of fallback configuration.
class FallbackPlaygroundPage extends StatefulWidget {
  /// Creates the fallback playground.
  const FallbackPlaygroundPage({this.deeplinkX, super.key});

  /// Optional launcher override used by widget tests.
  final DeeplinkX? deeplinkX;

  @override
  State<FallbackPlaygroundPage> createState() => _FallbackPlaygroundPageState();
}

class _FallbackPlaygroundPageState extends State<FallbackPlaygroundPage> {
  late final DeeplinkX _deeplinkX = widget.deeplinkX ?? DeeplinkX();
  FallbackPreset _preset = FallbackPreset.telegram;
  FallbackPolicy _policy = FallbackPolicy.web;
  UseCaseAvailability _availability = UseCaseAvailability.loading;
  bool _launching = false;
  DeeplinkLaunchResult? _lastResult;
  List<DeeplinkObservation> _attempts = [];
  int _probe = 0;

  DeeplinkFallback get _fallback => switch (_policy) {
    FallbackPolicy.disabled => DeeplinkFallback.none,
    FallbackPolicy.web => DeeplinkFallback.webOnly,
    FallbackPolicy.store => DeeplinkFallback.storeOnly,
    FallbackPolicy.storeThenWeb => DeeplinkFallback.storeThenWeb,
  };

  @override
  void initState() {
    super.initState();
    unawaited(_checkAvailability());
  }

  _FallbackTarget _target() {
    switch (_preset) {
      case FallbackPreset.telegram:
        final action = Telegram.openProfile(username: 'durov');
        return _FallbackTarget(action, action);
      case FallbackPreset.instagram:
        final action = Instagram.openProfile(username: 'instagram');
        return _FallbackTarget(action, action);
      case FallbackPreset.googleMaps:
        final action = GoogleMaps.view(
          coordinate: const Coordinate(latitude: 35.6892, longitude: 51.3890),
        );
        return _FallbackTarget(action, action);
      case FallbackPreset.facebook:
        final action = Facebook.openPage(pageId: 'facebookapp');
        return _FallbackTarget(action, action);
    }
  }

  Future<void> _checkAvailability() async {
    setState(() => _availability = UseCaseAvailability.loading);
    final probe = ++_probe;
    final target = _target();
    final availability = !target.app.supportedPlatforms.contains(_deeplinkX.currentPlatform)
        ? UseCaseAvailability.unsupported
        : await _deeplinkX.isAppInstalled(target.app)
        ? UseCaseAvailability.installed
        : UseCaseAvailability.notInstalled;
    if (!mounted || probe != _probe) {
      return;
    }
    setState(() => _availability = availability);
  }

  Future<void> _launch() async {
    if (_launching) {
      return;
    }
    setState(() => _launching = true);
    final target = _target();
    final attempts = <DeeplinkObservation>[];
    final result = await _deeplinkX.launchAction(target.action, fallback: _fallback, onAttempt: attempts.add);
    if (!mounted) {
      return;
    }
    setState(() {
      _launching = false;
      _lastResult = result;
      _attempts = attempts;
    });
    showLaunchResult(context, succeeded: result.succeeded);
  }

  String get _availabilityLabel => switch (_availability) {
    UseCaseAvailability.loading => 'Checking…',
    UseCaseAvailability.installed => 'Installed',
    UseCaseAvailability.notInstalled => 'Not installed',
    UseCaseAvailability.unsupported => 'Not native on this platform',
  };

  String get _policyDescription => switch (_policy) {
    FallbackPolicy.disabled => 'Only the native action is attempted.',
    FallbackPolicy.store => 'Try a compatible store if the native action fails.',
    FallbackPolicy.web => 'The action’s web URL is used when native launch fails.',
    FallbackPolicy.storeThenWeb => 'The matching store is tried before the action’s web URL.',
  };

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final lastResult = _lastResult;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const ScreenHeader(title: 'Fallback Playground'),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
                children: [
                  SelectCard(
                    label: 'Action preset',
                    child: DropdownButtonFormField<FallbackPreset>(
                      key: const ValueKey('fallback-preset'),
                      initialValue: _preset,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        isDense: true,
                        isCollapsed: true,
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.only(top: 4),
                      ),
                      style: TextStyle(fontSize: 14.5, color: palette.text, fontFamily: 'InstrumentSans'),
                      dropdownColor: palette.card,
                      items: [
                        for (final preset in FallbackPreset.values)
                          DropdownMenuItem(value: preset, child: Text(preset.label)),
                      ],
                      onChanged: _launching
                          ? null
                          : (preset) {
                              if (preset == null) {
                                return;
                              }
                              setState(() {
                                _preset = preset;
                                _lastResult = null;
                              });
                              unawaited(_checkAvailability());
                            },
                    ),
                  ),
                  const SizedBox(height: 12),
                  const LabelText('Fallback policy'),
                  const SizedBox(height: 8),
                  SegmentedPills(
                    key: const ValueKey('fallback-policy'),
                    options: [
                      for (final policy in FallbackPolicy.values)
                        SegmentedPillOption(
                          icon: _policyIcon(policy),
                          label: policy.label,
                          selected: policy == _policy,
                          onTap: _launching
                              ? () {}
                              : () => setState(() {
                                  _policy = policy;
                                  _lastResult = null;
                                }),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  StatusCard(
                    items: [
                      StatusItem(label: 'Platform', value: _deeplinkX.currentPlatform.value),
                      StatusItem(
                        label: 'Native status',
                        value: _availabilityLabel,
                        valueColor: switch (_availability) {
                          UseCaseAvailability.installed => AppPalette.statusInstalled,
                          UseCaseAvailability.unsupported => AppPalette.statusUnsupported,
                          UseCaseAvailability.loading || UseCaseAvailability.notInstalled => palette.faint,
                        },
                      ),
                      StatusItem(label: 'Configured policy', value: _policy.label),
                      StatusItem(
                        label: 'Last result',
                        value: lastResult == null
                            ? 'Not launched'
                            : lastResult.succeeded
                            ? 'Success'
                            : 'Failure',
                        valueColor: (lastResult?.succeeded ?? false) ? AppPalette.statusInstalled : palette.faint,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  NoteText(_policyDescription),
                  const SizedBox(height: 12),
                  AccentButton(
                    key: const ValueKey('launch-fallback-preset'),
                    label: 'Launch configured action',
                    icon: Icons.rocket_launch_rounded,
                    onPressed: _launch,
                  ),
                  const SizedBox(height: 12),
                  const LabelText('Route preview'),
                  Text(_deeplinkX.preview(_target().action, fallback: _fallback).map((r) => r.name).join(' → ')),
                  if (lastResult != null) ...[
                    const LabelText('Attempted routes'),
                    for (final event in _attempts)
                      Text('${event.providerId ?? 'custom'} · ${event.route.name} · ${event.outcome.name}'),
                    Text(switch (lastResult) {
                      DeeplinkLaunchSucceeded(:final route, :final usedFallback) =>
                        usedFallback ? 'Fallback accepted (${route.name})' : 'Primary route accepted (${route.name})',
                      DeeplinkLaunchFailed(:final reason) => reason.name,
                    }),
                  ],
                  const SizedBox(height: 12),
                  const NoteText(
                    'Success means the platform accepted a launch request.',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _policyIcon(FallbackPolicy policy) => switch (policy) {
    FallbackPolicy.disabled => Icons.block_rounded,
    FallbackPolicy.store => Icons.shopping_bag_rounded,
    FallbackPolicy.web => Icons.language_rounded,
    FallbackPolicy.storeThenWeb => Icons.storefront_rounded,
  };
}

class _FallbackTarget {
  const _FallbackTarget(this.app, this.action);

  final App app;
  final AppAction action;
}
