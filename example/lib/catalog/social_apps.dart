import 'package:deeplink_x/deeplink_x.dart';
import 'package:deeplink_x_example/catalog/models.dart';
import 'package:material_ui/material_ui.dart';

/// Social and communication apps shown in the example gallery.
final List<AppSpec> socialApps = [
  AppSpec(
    id: 'instagram',
    name: 'Instagram',
    assetName: 'assets/instagram.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Instagram.open()',
        buttonLabel: 'Open Instagram',
        runner: OpenAppRunner(Instagram.open),
      ),
      ActionSpec(
        icon: Icons.person_rounded,
        title: 'Open profile',
        apiLabel: 'Instagram.openProfile(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'instagram')],
        runner: AppActionRunner(
          (v) => Instagram.openProfile(username: v.value('username')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'telegram',
    name: 'Telegram',
    assetName: 'assets/telegram.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Telegram.open()',
        buttonLabel: 'Open Telegram',
        runner: OpenAppRunner(Telegram.open),
      ),
      ActionSpec(
        icon: Icons.person_rounded,
        title: 'Open profile',
        apiLabel: 'Telegram.openProfile(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'durov')],
        runner: AppActionRunner(
          (v) => Telegram.openProfile(username: v.value('username')),
        ),
      ),
      ActionSpec(
        icon: Icons.call_rounded,
        title: 'Profile by phone',
        apiLabel: 'Telegram.openProfileByPhoneNumber(phoneNumber)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'phone', label: 'Phone number', defaultValue: '14155552671')],
        runner: AppActionRunner(
          (v) => Telegram.openProfileByPhoneNumber(phoneNumber: v.value('phone')),
        ),
      ),
      ActionSpec(
        icon: Icons.send_rounded,
        title: 'Send message',
        apiLabel: 'Telegram.sendMessage(username, message)',
        buttonLabel: 'Send message',
        fields: const [
          ActionField(key: 'username', label: 'Username', defaultValue: 'durov'),
          ActionField(key: 'message', label: 'Message', defaultValue: 'Hello! How are you?'),
        ],
        runner: AppActionRunner(
          (v) => Telegram.sendMessage(
            username: v.value('username'),
            message: v.value('message'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.forward_to_inbox_rounded,
        title: 'Message by phone',
        apiLabel: 'Telegram.sendMessageByPhoneNumber(phoneNumber, message)',
        buttonLabel: 'Send message',
        fields: const [
          ActionField(key: 'phone', label: 'Phone number', defaultValue: '14155552671'),
          ActionField(key: 'message', label: 'Message', defaultValue: 'Hello! How are you?'),
        ],
        runner: AppActionRunner(
          (v) => Telegram.sendMessageByPhoneNumber(
            phoneNumber: v.value('phone'),
            message: v.value('message'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open message',
        apiLabel: 'Telegram.openMessage(username, messageId)',
        buttonLabel: 'Open message',
        fields: const [
          ActionField(key: 'username', label: 'Channel', defaultValue: 'telegram'),
          ActionField(key: 'messageId', label: 'Message ID', defaultValue: '123'),
        ],
        validate: (v) =>
            RegExp(r'^[A-Za-z][A-Za-z0-9_]{3,31}$').hasMatch(v.value('username')) &&
                (int.tryParse(v.value('messageId')) ?? 0) > 0
            ? null
            : 'Check the channel and message ID.',
        runner: AppActionRunner(
          (v) => Telegram.openMessage(username: v.value('username'), messageId: int.parse(v.value('messageId'))),
        ),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Preview invite',
        apiLabel: 'Telegram.openInvite(token)',
        buttonLabel: 'Preview invite',
        fields: const [ActionField(key: 'token', label: 'Invite token', defaultValue: 'demo_token')],
        validate: (v) => RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(v.value('token')) ? null : 'Enter an invitation token.',
        runner: AppActionRunner((v) => Telegram.openInvite(token: v.value('token'))),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open a Telegram bot',
        apiLabel: 'Telegram.startBot(username, parameter)',
        buttonLabel: 'Open a Telegram bot',
        fields: const [
          ActionField(key: 'username', label: 'Bot username', defaultValue: 'BotFather'),
          ActionField(key: 'parameter', label: 'Start parameter', optional: true),
        ],
        validate: (v) =>
            RegExp(r'^[A-Za-z][A-Za-z0-9_]{0,31}$').hasMatch(v.value('username')) &&
                RegExp(r'^[A-Za-z0-9_-]{0,64}$').hasMatch(v.value('parameter'))
            ? null
            : 'Check the bot username and start parameter.',
        runner: AppActionRunner(
          (v) => Telegram.startBot(username: v.value('username'), parameter: v.optionalValue('parameter')),
        ),
      ),
      ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Share a link through Telegram',
        apiLabel: 'Telegram.shareUrl(url, text)',
        buttonLabel: 'Share a link through Telegram',
        fields: const [
          ActionField(key: 'url', label: 'HTTPS URL', defaultValue: 'https://example.com/'),
          ActionField(key: 'text', label: 'Message', defaultValue: 'Hello', optional: true),
        ],
        validate: (v) {
          final uri = Uri.tryParse(v.value('url'));
          return uri != null && uri.isScheme('https') && uri.host.isNotEmpty && uri.userInfo.isEmpty
              ? null
              : 'Enter an HTTPS URL.';
        },
        runner: AppActionRunner(
          (v) => Telegram.shareUrl(url: Uri.parse(v.value('url')), text: v.optionalValue('text')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'whatsapp',
    name: 'WhatsApp',
    assetName: 'assets/whatsapp.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'WhatsApp.open()',
        buttonLabel: 'Open WhatsApp',
        runner: OpenAppRunner(WhatsApp.open),
      ),
      ActionSpec(
        icon: Icons.chat_rounded,
        title: 'Chat with number',
        apiLabel: 'WhatsApp.chat(phoneNumber, message)',
        buttonLabel: 'Start chat',
        fields: const [
          ActionField(key: 'phone', label: 'Phone number', defaultValue: '14155552671'),
          ActionField(key: 'message', label: 'Message (optional)', defaultValue: 'Hello! How are you?', optional: true),
        ],
        runner: AppActionRunner(
          (v) => WhatsApp.chat(
            phoneNumber: v.value('phone'),
            message: v.optionalValue('message'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.chat_rounded,
        title: 'Chat with username',
        apiLabel: 'WhatsApp.chatByUsername(username, message)',
        buttonLabel: 'Start chat',
        fields: const [
          ActionField(key: 'username', label: 'Username (without @)', defaultValue: 'example_user'),
          ActionField(key: 'message', label: 'Message (optional)', defaultValue: 'Hello! How are you?', optional: true),
        ],
        runner: AppActionRunner(
          (v) => WhatsApp.chatByUsername(
            username: v.value('username'),
            message: v.optionalValue('message'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.share_rounded,
        title: 'Share text',
        apiLabel: 'WhatsApp.shareText(text)',
        buttonLabel: 'Share',
        fields: const [
          ActionField(key: 'text', label: 'Share text', defaultValue: 'Try DeeplinkX for type-safe Flutter deeplinks.'),
        ],
        runner: AppActionRunner(
          (v) => WhatsApp.shareText(text: v.value('text')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'facebook',
    name: 'Facebook',
    assetName: 'assets/facebook.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Facebook.open()',
        buttonLabel: 'Open Facebook',
        runner: OpenAppRunner(Facebook.open),
      ),
      ActionSpec(
        icon: Icons.badge_rounded,
        title: 'Profile by ID',
        apiLabel: 'Facebook.openProfileById(id)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'id', label: 'Profile ID', defaultValue: '4')],
        runner: AppActionRunner(
          (v) => Facebook.openProfileById(id: v.value('id')),
        ),
      ),
      ActionSpec(
        icon: Icons.person_rounded,
        title: 'Profile by username',
        apiLabel: 'Facebook.openProfileByUsername(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'zuck')],
        runner: AppActionRunner(
          (v) => Facebook.openProfileByUsername(username: v.value('username')),
        ),
      ),
      ActionSpec(
        icon: Icons.flag_rounded,
        title: 'Open page',
        apiLabel: 'Facebook.openPage(pageId)',
        buttonLabel: 'Open page',
        fields: const [ActionField(key: 'pageId', label: 'Page ID', defaultValue: 'facebookapp')],
        runner: AppActionRunner(
          (v) => Facebook.openPage(pageId: v.value('pageId')),
        ),
      ),
      ActionSpec(
        icon: Icons.groups_rounded,
        title: 'Open group',
        apiLabel: 'Facebook.openGroup(groupId)',
        buttonLabel: 'Open group',
        fields: const [ActionField(key: 'groupId', label: 'Group ID', defaultValue: '231104380821004')],
        runner: AppActionRunner(
          (v) => Facebook.openGroup(groupId: v.value('groupId')),
        ),
      ),
      ActionSpec(
        icon: Icons.event_rounded,
        title: 'Open event',
        apiLabel: 'Facebook.openEvent(eventId)',
        buttonLabel: 'Open event',
        fields: const [ActionField(key: 'eventId', label: 'Event ID', defaultValue: '10155945715431729')],
        runner: AppActionRunner(
          (v) => Facebook.openEvent(eventId: v.value('eventId')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'linkedin',
    name: 'LinkedIn',
    assetName: 'assets/linkedin.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'LinkedIn.open()',
        buttonLabel: 'Open LinkedIn',
        runner: OpenAppRunner(LinkedIn.open),
      ),
      ActionSpec(
        icon: Icons.person_rounded,
        title: 'Open profile',
        apiLabel: 'LinkedIn.openProfile(profileId)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'profileId', label: 'Profile ID', defaultValue: 'satyanadella')],
        runner: AppActionRunner(
          (v) => LinkedIn.openProfile(profileId: v.value('profileId')),
        ),
      ),
      ActionSpec(
        icon: Icons.business_center_rounded,
        title: 'Company page',
        apiLabel: 'LinkedIn.openCompany(companyId)',
        buttonLabel: 'Open company',
        fields: const [ActionField(key: 'companyId', label: 'Company ID', defaultValue: 'microsoft')],
        runner: AppActionRunner(
          (v) => LinkedIn.openCompany(companyId: v.value('companyId')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'youtube',
    name: 'YouTube',
    assetName: 'assets/youtube.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'YouTube.open()',
        buttonLabel: 'Open YouTube',
        runner: OpenAppRunner(YouTube.open),
      ),
      ActionSpec(
        icon: Icons.play_circle_rounded,
        title: 'Open video',
        apiLabel: 'YouTube.openVideo(videoId)',
        buttonLabel: 'Open video',
        fields: const [ActionField(key: 'videoId', label: 'Video ID', defaultValue: 'dQw4w9WgXcQ')],
        runner: AppActionRunner(
          (v) => YouTube.openVideo(videoId: v.value('videoId')),
        ),
      ),
      ActionSpec(
        icon: Icons.subscriptions_rounded,
        title: 'Open channel',
        apiLabel: 'YouTube.openChannel(channelId)',
        buttonLabel: 'Open channel',
        fields: const [ActionField(key: 'channelId', label: 'Channel ID', defaultValue: 'UCq-Fj5jknLsUf-MWSy4_brA')],
        runner: AppActionRunner(
          (v) => YouTube.openChannel(channelId: v.value('channelId')),
        ),
      ),
      ActionSpec(
        icon: Icons.playlist_play_rounded,
        title: 'Open playlist',
        apiLabel: 'YouTube.openPlaylist(playlistId)',
        buttonLabel: 'Open playlist',
        fields: const [
          ActionField(key: 'playlistId', label: 'Playlist ID', defaultValue: 'PLjxrf2q8roU23XGwz3Km7sQZFTdB996iG'),
        ],
        runner: AppActionRunner(
          (v) => YouTube.openPlaylist(playlistId: v.value('playlistId')),
        ),
      ),
      ActionSpec(
        icon: Icons.search_rounded,
        title: 'Search',
        apiLabel: 'YouTube.search(query)',
        buttonLabel: 'Search',
        fields: const [ActionField(key: 'query', label: 'Query', defaultValue: 'flutter deeplinks')],
        runner: AppActionRunner(
          (v) => YouTube.search(query: v.value('query')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'twitter',
    name: 'Twitter',
    assetName: 'assets/twitter.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Twitter.open()',
        buttonLabel: 'Open Twitter',
        runner: OpenAppRunner(Twitter.open),
      ),
      ActionSpec(
        icon: Icons.person_rounded,
        title: 'Open profile',
        apiLabel: 'Twitter.openProfile(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'jack')],
        runner: AppActionRunner(
          (v) => Twitter.openProfile(username: v.value('username')),
        ),
      ),
      ActionSpec(
        icon: Icons.chat_bubble_rounded,
        title: 'Open tweet',
        apiLabel: 'Twitter.openTweet(tweetId)',
        buttonLabel: 'Open tweet',
        fields: const [ActionField(key: 'tweetId', label: 'Tweet ID', defaultValue: '20')],
        runner: AppActionRunner(
          (v) => Twitter.openTweet(tweetId: v.value('tweetId')),
        ),
      ),
      ActionSpec(
        icon: Icons.search_rounded,
        title: 'Search',
        apiLabel: 'Twitter.search(query)',
        buttonLabel: 'Search',
        fields: const [ActionField(key: 'query', label: 'Query', defaultValue: 'deeplink_x')],
        runner: AppActionRunner(
          (v) => Twitter.search(query: v.value('query')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'threads',
    name: 'Threads',
    assetName: 'assets/threads.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Threads.open()',
        buttonLabel: 'Open Threads',
        runner: OpenAppRunner(Threads.open),
      ),
      ActionSpec(
        icon: Icons.person_rounded,
        title: 'Open profile',
        apiLabel: 'Threads.openProfile(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'zuck')],
        runner: AppActionRunner(
          (v) => Threads.openProfile(username: v.value('username')),
        ),
      ),
      ActionSpec(
        icon: Icons.article_rounded,
        title: 'Open post',
        apiLabel: 'Threads.openPost(username, postId)',
        buttonLabel: 'Open post',
        fields: const [
          ActionField(key: 'username', label: 'Username', defaultValue: 'zuck'),
          ActionField(key: 'postId', label: 'Post ID', defaultValue: 'DY11ZLWG_eY'),
        ],
        runner: AppActionRunner(
          (v) => Threads.openPost(
            username: v.value('username'),
            postId: v.value('postId'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.forum_rounded,
        title: 'Open comments',
        apiLabel: 'Threads.openComments(username, postId)',
        buttonLabel: 'Open comments',
        fields: const [
          ActionField(key: 'username', label: 'Username', defaultValue: 'zuck'),
          ActionField(key: 'postId', label: 'Post ID', defaultValue: 'DY11ZLWG_eY'),
        ],
        runner: AppActionRunner(
          (v) => Threads.openComments(
            username: v.value('username'),
            postId: v.value('postId'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.edit_rounded,
        title: 'Create post',
        apiLabel: 'Threads.createPost(text)',
        buttonLabel: 'Create post',
        fields: const [ActionField(key: 'text', label: 'Text', defaultValue: 'Hello from DeeplinkX')],
        runner: AppActionRunner(
          (v) => Threads.createPost(text: v.value('text')),
        ),
      ),
      ActionSpec(
        icon: Icons.search_rounded,
        title: 'Search',
        apiLabel: 'Threads.search(query)',
        buttonLabel: 'Search',
        fields: const [ActionField(key: 'query', label: 'Query', defaultValue: 'flutter')],
        runner: AppActionRunner(
          (v) => Threads.search(query: v.value('query')),
        ),
      ),
      ActionSpec(
        icon: Icons.tag_rounded,
        title: 'Open topic tag',
        apiLabel: 'Threads.openTag(tag)',
        buttonLabel: 'Open tag',
        fields: const [ActionField(key: 'tag', label: 'Tag', defaultValue: 'Flutter')],
        runner: AppActionRunner(
          (v) => Threads.openTag(tag: v.value('tag')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'pinterest',
    name: 'Pinterest',
    assetName: 'assets/pinterest.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Pinterest.open()',
        buttonLabel: 'Open Pinterest',
        runner: OpenAppRunner(Pinterest.open),
      ),
      ActionSpec(
        icon: Icons.person_rounded,
        title: 'Open profile',
        apiLabel: 'Pinterest.openProfile(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'pinterest')],
        runner: AppActionRunner(
          (v) => Pinterest.openProfile(username: v.value('username')),
        ),
      ),
      ActionSpec(
        icon: Icons.push_pin_rounded,
        title: 'Open pin',
        apiLabel: 'Pinterest.openPin(pinId)',
        buttonLabel: 'Open pin',
        fields: const [ActionField(key: 'pinId', label: 'Pin ID', defaultValue: '1120622319784769688')],
        runner: AppActionRunner(
          (v) => Pinterest.openPin(pinId: v.value('pinId')),
        ),
      ),
      ActionSpec(
        icon: Icons.search_rounded,
        title: 'Search',
        apiLabel: 'Pinterest.search(query)',
        buttonLabel: 'Search',
        fields: const [ActionField(key: 'query', label: 'Query', defaultValue: 'minimal ui')],
        runner: AppActionRunner(
          (v) => Pinterest.search(query: v.value('query')),
        ),
      ),
      ActionSpec(
        icon: Icons.dashboard_rounded,
        title: 'Open board',
        apiLabel: 'Pinterest.openBoard(username, board)',
        buttonLabel: 'Open board',
        fields: const [
          ActionField(key: 'username', label: 'Username', defaultValue: 'pinterest'),
          ActionField(key: 'board', label: 'Board', defaultValue: 'official-news'),
        ],
        runner: AppActionRunner(
          (v) => Pinterest.openBoard(
            username: v.value('username'),
            board: v.value('board'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'tiktok',
    name: 'TikTok',
    assetName: 'assets/tiktok.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'TikTok.open()',
        buttonLabel: 'Open TikTok',
        runner: OpenAppRunner(TikTok.open),
      ),
      ActionSpec(
        icon: Icons.person_rounded,
        title: 'Open profile',
        apiLabel: 'TikTok.openProfile(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'tiktok')],
        runner: AppActionRunner(
          (v) => TikTok.openProfile(username: v.value('username')),
        ),
      ),
      ActionSpec(
        icon: Icons.play_circle_rounded,
        title: 'Open video',
        apiLabel: 'TikTok.openVideo(username, videoId)',
        buttonLabel: 'Open video',
        fields: const [
          ActionField(key: 'username', label: 'Username', defaultValue: 'tiktok'),
          ActionField(key: 'videoId', label: 'Video ID', defaultValue: '7511774168241704222'),
        ],
        runner: AppActionRunner(
          (v) => TikTok.openVideo(
            videoId: v.value('videoId'),
            username: v.value('username'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.tag_rounded,
        title: 'Open tag',
        apiLabel: 'TikTok.openTag(tagName)',
        buttonLabel: 'Open tag',
        fields: const [ActionField(key: 'tagName', label: 'Tag', defaultValue: 'flutter')],
        runner: AppActionRunner(
          (v) => TikTok.openTag(tagName: v.value('tagName')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'zoom',
    name: 'Zoom',
    assetName: 'assets/zoom.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Zoom.open()',
        buttonLabel: 'Open Zoom',
        runner: OpenAppRunner(Zoom.open),
      ),
      ActionSpec(
        icon: Icons.videocam_rounded,
        title: 'Join meeting',
        apiLabel: 'Zoom.joinMeeting(meetingId, password, displayName)',
        buttonLabel: 'Join meeting',
        fields: const [
          ActionField(key: 'meetingId', label: 'Meeting ID', placeholder: '0000000000'),
          ActionField(key: 'password', label: 'Password (optional)', optional: true),
          ActionField(key: 'displayName', label: 'Display name (optional)', optional: true),
        ],
        runner: AppActionRunner(
          (v) => Zoom.joinMeeting(
            meetingId: v.value('meetingId'),
            password: v.optionalValue('password'),
            displayName: v.optionalValue('displayName'),
          ),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'slack',
    name: 'Slack',
    assetName: 'assets/slack.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Slack.open()',
        buttonLabel: 'Open Slack',
        runner: OpenAppRunner(Slack.open),
      ),
      ActionSpec(
        icon: Icons.workspaces_rounded,
        title: 'Open team',
        apiLabel: 'Slack.openTeam(teamId)',
        buttonLabel: 'Open team',
        fields: const [ActionField(key: 'teamId', label: 'Workspace ID', placeholder: 'T00000000')],
        runner: AppActionRunner(
          (v) => Slack.openTeam(teamId: v.value('teamId')),
        ),
      ),
      ActionSpec(
        icon: Icons.tag_rounded,
        title: 'Open channel',
        apiLabel: 'Slack.openChannel(teamId, channelId)',
        buttonLabel: 'Open channel',
        fields: const [
          ActionField(key: 'teamId', label: 'Workspace ID', placeholder: 'T00000000'),
          ActionField(key: 'channelId', label: 'Channel ID', placeholder: 'C00000000'),
        ],
        runner: AppActionRunner(
          (v) => Slack.openChannel(
            teamId: v.value('teamId'),
            channelId: v.value('channelId'),
          ),
        ),
      ),
      ActionSpec(
        icon: Icons.person_rounded,
        title: 'Open user',
        apiLabel: 'Slack.openUser(teamId, userId)',
        buttonLabel: 'Open user',
        fields: const [
          ActionField(key: 'teamId', label: 'Workspace ID', placeholder: 'T00000000'),
          ActionField(key: 'userId', label: 'User ID', placeholder: 'U00000000'),
        ],
        runner: AppActionRunner(
          (v) => Slack.openUser(teamId: v.value('teamId'), userId: v.value('userId')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'chatgpt',
    name: 'ChatGPT',
    assetName: 'assets/chatgpt.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'ChatGPT.open()',
        buttonLabel: 'Open ChatGPT',
        runner: OpenAppRunner(ChatGPT.open),
      ),
      ActionSpec(
        icon: Icons.forum_rounded,
        title: 'Open shared conversation',
        apiLabel: 'ChatGPT.openSharedConversation(shareId)',
        buttonLabel: 'Open shared conversation',
        fields: const [ActionField(key: 'shareId', label: 'Share ID', defaultValue: 'abc123')],
        runner: AppActionRunner(
          (v) => ChatGPT.openSharedConversation(shareId: v.value('shareId')),
        ),
      ),
      ActionSpec(
        icon: Icons.smart_toy_rounded,
        title: 'Open GPT',
        apiLabel: 'ChatGPT.openGpt(gptId)',
        buttonLabel: 'Open GPT',
        fields: const [ActionField(key: 'gptId', label: 'GPT ID', defaultValue: 'g-NfGMjwvdl')],
        runner: AppActionRunner(
          (v) => ChatGPT.openGpt(gptId: v.value('gptId')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'netflix',
    name: 'Netflix',
    assetName: 'assets/netflix.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Netflix.open()',
        buttonLabel: 'Open Netflix',
        runner: OpenAppRunner(Netflix.open),
      ),
      ActionSpec(
        icon: Icons.movie_rounded,
        title: 'Open title',
        apiLabel: 'Netflix.openTitle(titleId)',
        buttonLabel: 'Open title',
        fields: const [ActionField(key: 'titleId', label: 'Title ID', defaultValue: '81215567')],
        runner: AppActionRunner(
          (v) => Netflix.openTitle(titleId: v.value('titleId')),
        ),
      ),
      ActionSpec(
        icon: Icons.play_circle_rounded,
        title: 'Watch title',
        apiLabel: 'Netflix.watchTitle(titleId)',
        buttonLabel: 'Watch title',
        fields: const [ActionField(key: 'titleId', label: 'Title ID', defaultValue: '81215567')],
        runner: AppActionRunner(
          (v) => Netflix.watchTitle(titleId: v.value('titleId')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'temu',
    name: 'Temu',
    assetName: 'assets/temu.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Temu.open()',
        buttonLabel: 'Open Temu',
        runner: OpenAppRunner(Temu.open),
      ),
      ActionSpec(
        icon: Icons.link_rounded,
        title: 'Open link',
        apiLabel: 'Temu.openLink(link)',
        buttonLabel: 'Open Temu link',
        fields: const [
          ActionField(
            key: 'link',
            label: 'Temu link',
            defaultValue: 'https://www.temu.com/search_result.html?search_key=shoes',
          ),
        ],
        runner: AppActionRunner(
          (v) => Temu.openLink(link: Uri.parse(v.value('link'))),
        ),
      ),
      ActionSpec(
        icon: Icons.search_rounded,
        title: 'Search',
        apiLabel: 'Temu.search(query)',
        buttonLabel: 'Search Temu',
        fields: const [ActionField(key: 'query', label: 'Search query', defaultValue: 'running shoes')],
        runner: AppActionRunner(
          (v) => Temu.search(query: v.value('query')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'snapchat',
    name: 'Snapchat',
    assetName: 'assets/snapchat.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'Snapchat.open()',
        buttonLabel: 'Open Snapchat',
        runner: OpenAppRunner(Snapchat.open),
      ),
      ActionSpec(
        icon: Icons.person_rounded,
        title: 'Open profile',
        apiLabel: 'Snapchat.openProfile(username)',
        buttonLabel: 'Open profile',
        fields: const [ActionField(key: 'username', label: 'Username', defaultValue: 'snapchat')],
        runner: AppActionRunner(
          (v) => Snapchat.openProfile(username: v.value('username')),
        ),
      ),
    ],
  ),
  AppSpec(
    id: 'capcut',
    name: 'CapCut',
    assetName: 'assets/capcut.png',
    category: CatalogCategory.social,
    actions: [
      const ActionSpec(
        icon: Icons.open_in_new_rounded,
        title: 'Open app',
        apiLabel: 'CapCut.open()',
        buttonLabel: 'Open CapCut',
        runner: OpenAppRunner(CapCut.open),
      ),
      ActionSpec(
        icon: Icons.video_library_rounded,
        title: 'Open template',
        apiLabel: 'CapCut.openTemplate(templateLink)',
        buttonLabel: 'Open template',
        fields: const [
          ActionField(
            key: 'templateLink',
            label: 'Template link',
            defaultValue: 'https://www.capcut.com/template-detail/example/1',
          ),
        ],
        runner: AppActionRunner(
          (v) => CapCut.openTemplate(templateLink: Uri.parse(v.value('templateLink'))),
        ),
      ),
    ],
  ),
];
