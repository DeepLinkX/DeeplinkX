import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Local artwork keyed by the same identifiers used by the setup CLI.
const providerAssets = <String, String>{
  'kakao_talk': 'assets/kakao_talk.jpg',
  'we_chat': 'assets/we_chat.jpg',
  'zalo': 'assets/zalo.jpg',
};

/// Communication workflows with editable inputs.
final providerSpecs = <AppSpec>[
  AppSpec(
    id: 'kakao_talk',
    name: 'KakaoTalk',
    assetName: providerAssets['kakao_talk']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'KakaoTalk.open()',
        buttonLabel: 'Open KakaoTalk',
        runner: OpenAppRunner(KakaoTalk.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open chat',
        apiLabel: 'KakaoTalk.openChat(account)',
        buttonLabel: 'Open chat',
        fields: const [ActionField(key: 'account', label: 'Account', defaultValue: '_example')],
        runner: AppActionRunner((v) => KakaoTalk.openChat(account: v.value('account'))),
      ),
    ],
  ),
  AppSpec(
    id: 'we_chat',
    name: 'WeChat',
    assetName: providerAssets['we_chat']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'WeChat.open()',
        buttonLabel: 'Open WeChat',
        runner: OpenAppRunner(WeChat.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open article',
        apiLabel: 'WeChat.openArticle(articleId)',
        buttonLabel: 'Open article',
        fields: const [ActionField(key: 'articleId', label: 'Article ID', defaultValue: '123')],
        runner: AppActionRunner((v) => WeChat.openArticle(articleId: v.value('articleId'))),
      ),
    ],
  ),
  AppSpec(
    id: 'zalo',
    name: 'Zalo',
    assetName: providerAssets['zalo']!,
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Zalo.open()',
        buttonLabel: 'Open Zalo',
        runner: OpenAppRunner(Zalo.open),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open profile',
        apiLabel: 'Zalo.openProfile(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'example')],
        runner: AppActionRunner((v) => Zalo.openProfile(username: v.value('username'))),
      ),
    ],
  ),
];
