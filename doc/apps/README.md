# Verified providers and actions

Each ID can be passed to the setup CLI. Use `--apps` for content and navigation providers and `--stores` for stores. Select a guide for platform configuration and provider requirements.

## Social, messaging and content

| Provider | CLI ID | Actions |
| --- | --- | --- |
| [CapCut](capcut.md) | `capcut` | `open`, `openTemplate` |
| [ChatGPT](chatgpt.md) | `chatgpt` | `open`, `openSharedConversation`, `openGpt` |
| [Facebook](facebook.md) | `facebook` | `open`, `openProfileById`, `openProfileByUsername`, `openPage`, `openGroup`, `openEvent` |
| [Instagram](instagram.md) | `instagram` | `open`, `openProfile` |
| [LinkedIn](linkedin.md) | `linkedin` | `open`, `openProfile`, `openCompany` |
| [Netflix](netflix.md) | `netflix` | `open`, `openTitle`, `watchTitle` |
| [Pinterest](pinterest.md) | `pinterest` | `open`, `openProfile`, `openPin`, `search`, `openBoard` |
| [Slack](slack.md) | `slack` | `open`, `openTeam`, `openChannel`, `openUser` |
| [Snapchat](snapchat.md) | `snapchat` | `open`, `openProfile` |
| [Telegram](telegram.md) | `telegram` | `open`, `openProfile`, `openProfileByPhoneNumber`, `sendMessage`, `sendMessageByPhoneNumber` |
| [Temu](temu.md) | `temu` | `open`, `openLink`, `search` |
| [Threads](threads.md) | `threads` | `open`, `openProfile`, `openPost`, `openComments`, `createPost`, `search`, `openTag` |
| [TikTok](tiktok.md) | `tiktok` | `open`, `openProfile`, `openVideo`, `openTag` |
| [Twitter](twitter.md) | `twitter` | `open`, `openProfile`, `openTweet`, `search` |
| [WhatsApp](whatsapp.md) | `whatsapp` | `open`, `chat`, `chatByUsername`, `shareText` |
| [YouTube](youtube.md) | `youtube` | `open`, `openVideo`, `openChannel`, `openPlaylist`, `search` |
| [Zoom](zoom.md) | `zoom` | `open`, `joinMeeting` |

## Navigation

| Provider | CLI ID | Actions |
| --- | --- | --- |
| [2GIS](2gis.md) | `2gis` | `open`, `view`, `directionsWithCoords` |
| [Air Navigation Pro](air_navigation_pro.md) | `air_navigation_pro` | `open`, `view`, `directTo`, `directionsWithCoords` |
| [Amap](amap.md) | `amap` | `open`, `myLocation`, `view`, `search`, `directions`, `directionsWithCoords` |
| [Apple Maps](apple_maps.md) | `apple_maps` | `open`, `view`, `search`, `directions`, `directionsWithCoords` |
| [Baidu Maps](baidu_maps.md) | `baidu_maps` | `open`, `view`, `search`, `nearbySearch`, `line`, `directions`, `directionsWithCoords`, `navigate` |
| [Citymapper](citymapper.md) | `citymapper` | `open`, `view`, `directionsWithCoords` |
| [CoPilot](copilot.md) (Truck license required for URL launches) | `copilot` | `open`, `view`, `directionsWithCoords` |
| [Google Maps](google_maps.md) | `google_maps` | `open`, `view`, `search`, `directions`, `directionsWithCoords` |
| [HERE WeGo](here_wego.md) | `here_wego` | `open`, `view`, `directionsWithCoords` |
| [KakaoMap](kakao_map.md) | `kakao_map` | `open`, `view`, `directionsWithCoords` |
| [Mappls](mappls.md) | `mappls` | `open`, `view`, `directionsWithCoords` |
| [Mapy.com](mapy_cz.md) | `mapy_cz` | `open`, `view`, `search`, `directionsWithCoords` |
| [Moovit](moovit.md) | `moovit` | `open`, `view`, `directionsWithCoords` |
| [NAVER Map](naver_map.md) | `naver_map` | `open`, `view`, `search`, `busSearch`, `directionsWithCoords`, `navigate`, `safeDriving` |
| [Neshan](neshan.md) | `neshan` | `open`, `view`, `directionsWithCoords` |
| [OsmAnd](osmand.md) | `osmand` | `open`, `view`, `directionsWithCoords` |
| [Sygic](sygic.md) | `sygic` | `open`, `view`, `directionsWithCoords` |
| [Sygic Truck](sygic_truck.md) | `sygic_truck` | `open`, `view`, `directionsWithCoords` |
| [Tencent Maps](tencent_maps.md) | `tencent_maps` | `open`, `view`, `search`, `nearbySearch`, `directionsWithCoords` |
| [TMAP](tmap.md) | `tmap` | `open`, `view`, `directionsWithCoords` |
| [TomTom GO Expert](tomtom_go_expert.md) | `tomtom_go_expert` | `open`, `view`, `directionsWithCoords` |
| [TomTom GO Fleet](tomtom_go_fleet.md) | `tomtom_go_fleet` | `open`, `view`, `directionsWithCoords` |
| [Waze](waze.md) | `waze` | `open`, `view`, `search`, `directions`, `directionsWithCoords` |
| [Yandex Maps](yandex_maps.md) | `yandex_maps` | `open`, `openMap`, `view`, `search`, `organization`, `whatIsHere`, `directionsWithCoords`, `panorama` |
| [Yandex Navigator](yandex_navigator.md) | `yandex_navigator` | `open`, `view`, `search`, `directionsWithCoords` |

## Stores

| Provider | CLI ID | Actions |
| --- | --- | --- |
| [AppGallery](stores/huawei_app_gallery_store.md) | `huawei_app_gallery` | `open`, `openAppPage` |
| [Cafe Bazaar](stores/cafe_bazaar_store.md) | `cafe_bazaar` | `open`, `openAppPage` |
| [iOS App Store](stores/ios_app_store.md) | `ios_app_store` | `open`, `openAppPage`, `rateApp` |
| [Mac App Store](stores/mac_app_store.md) | `mac_app_store` | `open`, `openAppPage`, `rateApp` |
| [Microsoft Store](stores/microsoft_store.md) | `microsoft_store` | `open`, `openAppPage`, `rateApp` |
| [Myket](stores/myket_store.md) | `myket` | `open`, `openAppPage`, `rateApp` |
| [Play Store](stores/play_store.md) | `play_store` | `open`, `openAppPage` |

## Shopping actions

| Provider | CLI ID | Actions |
| --- | --- | --- |
| [Amazon Shopping](amazon_shopping.md) | `amazon_shopping` | `open`, `openProduct` |
| [Digikala](digikala.md) | `digikala` | `open`, `openProduct`, `openProductVariant` |
| [eBay](amazon_shopping.md) | `ebay` | `open`, `openItem` |
| [Etsy](etsy.md) | `etsy` | `open`, `openShop`, `openListing` |
| [Shop](etsy.md) | `shop` | `open`, `openProduct` |
| [Torob](digikala.md) | `torob` | `open`, `openProduct`, `openComparison` |
