import 'package:deeplink_x/deeplink_x.dart';

/// Invoke from a user gesture with the appropriate inputs.
Future<void> showExample() async {
  await DeeplinkX().launchAction(KakaoTalk.openLink(link: Uri.parse('https://pf.kakao.com/_example/chat')));
}
