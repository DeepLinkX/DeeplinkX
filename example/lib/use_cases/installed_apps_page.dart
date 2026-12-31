import 'dart:async';

import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/catalog.dart';
import 'package:deeplink_x_example/theme/app_theme.dart';
import 'package:deeplink_x_example/use_cases/use_case_support.dart';
import 'package:deeplink_x_example/widgets/blocks.dart';
import 'package:deeplink_x_example/widgets/list_row.dart';
import 'package:deeplink_x_example/widgets/screen_header.dart';
import 'package:material_ui/material_ui.dart';

/// Demonstrates native installation checks for every supported app and store.
class InstalledAppsPage extends StatefulWidget {
  /// Creates the installed-apps use case.
  const InstalledAppsPage({this.deeplinkX, super.key});

  /// Optional launcher override used by widget tests.
  final DeeplinkX? deeplinkX;

  @override
  State<InstalledAppsPage> createState() => _InstalledAppsPageState();
}

class _InstalledAppsPageState extends State<InstalledAppsPage> {
  late final DeeplinkX _deeplinkX = widget.deeplinkX ?? DeeplinkX();
  late final List<_InstalledItem> _items = _buildItems();
  late List<UseCaseAvailability> _availability;
  bool _refreshing = false;
  int? _launchingIndex;

  @override
  void initState() {
    super.initState();
    _availability = List.filled(_items.length, UseCaseAvailability.loading);
    unawaited(_refresh());
  }

  List<_InstalledItem> _buildItems() => [
    for (final spec in [...catalogApps, ...catalogStores])
      _InstalledItem(
        const {'hushmail', 'infomaniak_mail', 'mail_com', 'mail_ru', 'my_mail', 'shortwave'}.contains(spec.id)
            ? 'Mail'
            : switch (spec.category) {
                CatalogCategory.social => 'Apps',
                CatalogCategory.maps => 'Maps',
                CatalogCategory.stores => 'Stores',
              },
        spec.name,
        (spec.actions.first.runner as OpenAppRunner).build(),
        spec.assetName,
      ),
  ];

  Future<void> _refresh() async {
    if (_refreshing) {
      return;
    }
    setState(() {
      _refreshing = true;
      _availability = List.filled(_items.length, UseCaseAvailability.loading);
    });
    final statuses = await Future.wait(
      _items.map((item) async {
        if (!item.app.supportedPlatforms.contains(_deeplinkX.currentPlatform)) {
          return UseCaseAvailability.unsupported;
        }
        final installed = await _deeplinkX.isAppInstalled(item.app);
        return installed ? UseCaseAvailability.installed : UseCaseAvailability.notInstalled;
      }),
    );
    if (!mounted) {
      return;
    }
    setState(() {
      _availability = statuses;
      _refreshing = false;
    });
  }

  Future<void> _launch(int index) async {
    if (_launchingIndex != null || _availability[index] != UseCaseAvailability.installed) {
      return;
    }
    setState(() => _launchingIndex = index);
    final result = await _deeplinkX.launchApp(_items[index].app, fallback: DeeplinkFallback.none);
    if (!mounted) {
      return;
    }
    setState(() => _launchingIndex = null);
    showLaunchResult(context, succeeded: result.succeeded);
  }

  String _status(UseCaseAvailability availability) => switch (availability) {
    UseCaseAvailability.loading => 'Checking…',
    UseCaseAvailability.installed => 'Installed',
    UseCaseAvailability.notInstalled => 'Not detected',
    UseCaseAvailability.unsupported => 'Unsupported on ${_deeplinkX.currentPlatform.value}',
  };

  Color? _dotColor(UseCaseAvailability availability) => switch (availability) {
    UseCaseAvailability.loading => null,
    UseCaseAvailability.installed => AppPalette.statusInstalled,
    UseCaseAvailability.notInstalled => AppPalette.statusMissing,
    UseCaseAvailability.unsupported => AppPalette.statusUnsupported,
  };

  OptionRow _row(int index, {required bool showDivider}) {
    final item = _items[index];
    final availability = _availability[index];
    return OptionRow(
      key: ValueKey('installed-${item.title}'),
      title: item.title,
      assetName: item.assetName,
      statusText: _status(availability),
      statusDotColor: _dotColor(availability),
      enabled: availability == UseCaseAvailability.installed && _launchingIndex == null,
      showDivider: showDivider,
      trailingIcon: availability == UseCaseAvailability.installed ? Icons.open_in_new_rounded : Icons.remove_rounded,
      trailing: _launchingIndex == index
          ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
          : null,
      onTap: () => _launch(index),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sections = <Widget>[
      const NoteText(
        'An app may be installed but hidden by platform visibility settings. Tap a detected app to open it without fallbacks.',
      ),
    ];
    for (var index = 0; index < _items.length; index++) {
      final item = _items[index];
      if (index == 0 || item.category != _items[index - 1].category) {
        var end = index;
        while (end < _items.length && _items[end].category == item.category) {
          end++;
        }
        sections
          ..add(const SizedBox(height: 12))
          ..add(LabelText(item.category))
          ..add(const SizedBox(height: 8))
          ..add(RowsCard(children: [for (var i = index; i < end; i++) _row(i, showDivider: i < end - 1)]));
      }
    }
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            ScreenHeader(
              title: 'Installed Apps',
              trailing: HeaderIconButton(
                key: const ValueKey('refresh-installed-apps'),
                icon: Icons.refresh_rounded,
                tooltip: 'Refresh',
                onPressed: _refreshing ? null : _refresh,
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _refresh,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
                  children: sections,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InstalledItem {
  const _InstalledItem(this.category, this.title, this.app, this.assetName);

  final String category;
  final String title;
  final App app;
  final String assetName;
}
