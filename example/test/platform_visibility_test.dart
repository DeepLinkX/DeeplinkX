import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Android visibility contains every queried package exactly once', () async {
    final manifest = await File('android/app/src/main/AndroidManifest.xml').readAsString();
    const packages = [
      'com.lemon.lvoverseas',
      'com.snapchat.android',
      'com.einnovation.temu',
      'com.netflix.mediaclient',
      'com.openai.chatgpt',
      'com.linkedin.android',
      'com.instagram.android',
      'com.whatsapp',
      'org.telegram.messenger',
      'com.facebook.katana',
      'com.google.android.youtube',
      'com.twitter.android',
      'com.instagram.barcelona',
      'com.pinterest',
      'com.zhiliaoapp.musically',
      'us.zoom.videomeetings',
      'com.Slack',
      'com.google.android.apps.maps',
      'com.waze',
      'com.sygic.aura',
      'com.sygic.truck',
      'com.alk.copilot.mapviewer',
      'com.tomtom.gplay.navapp.gofleet',
      'com.tomtom.gplay.navapp',
      'org.rajman.neshan.traffic.tehran.navigator',
      'com.autonavi.minimap',
      'com.tranzmate',
      'com.xample.airnavigation',
      'com.mmi.maps',
      'cz.seznam.mapy',
      'com.skt.tmap.ku',
      'net.daum.android.map',
      'com.here.app.maps',
      'com.citymapper.app.release',
      'net.osmand',
      'com.baidu.BaiduMap',
      'com.nhn.android.nmap',
      'ru.dublgis.dgismobile',
      'ru.yandex.yandexmaps',
      'ru.yandex.yandexnavi',
      'com.tencent.map',
      'com.android.vending',
      'com.huawei.appmarket',
      'com.farsitel.bazaar',
      'ir.mservices.market',
    ];
    for (final package in packages) {
      expect(_occurrences(manifest, '<package android:name="$package" />'), 1, reason: package);
    }
  });

  test('Android visibility contains navigation schemes exactly once', () async {
    final manifest = await File('android/app/src/main/AndroidManifest.xml').readAsString();

    expect(_occurrences(manifest, '<data android:scheme="yandexnavi" />'), 1);
    expect(_occurrences(manifest, '<data android:scheme="qqmap" />'), 1);
    expect(_occurrences(manifest, '<data android:scheme="nmap" />'), 1);
  });

  test('iOS visibility contains every queried scheme exactly once', () async {
    final infoPlist = await File('ios/Runner/Info.plist').readAsString();
    const schemes = [
      'capcut',
      'snapchat',
      'temu',
      'nflx',
      'chatgpt',
      'instagram',
      'tg',
      'fb',
      'whatsapp',
      'linkedin',
      'youtube',
      'twitter',
      'pinterest',
      'tiktok',
      'zoomus',
      'slack',
      'tomtomgo',
      'comgooglemaps',
      'waze',
      'maps',
      'com.sygic.aura',
      'barcelona',
      'neshan',
      'iosamap',
      'moovit',
      'airnavpro',
      'mappls',
      'szn-mapy',
      'tmap',
      'kakaomap',
      'copilot',
      'here-location',
      'citymapper',
      'osmandmaps',
      'baidumap',
      'dgis',
      'yandexmaps',
      'yandexnavi',
      'qqmap',
      'nmap',
      'itms-apps',
    ];
    final profiles = <String>[];
    for (final profile in ['social', 'maps', 'maps-extra', 'mail']) {
      final xml = File('ios/profiles/$profile.plist').readAsStringSync();
      if (profile == 'social') {
        expect(xml, infoPlist);
      }
      final array = xml.split('LSApplicationQueriesSchemes').last.split('</array>').first;
      final entries = RegExp('<string>(.*?)</string>').allMatches(array).map((m) => m[1]).toList();
      expect(entries.length, lessThanOrEqualTo(25));
      expect(entries.toSet().length, entries.length);
      profiles.add(array);
    }
    for (final scheme in schemes) {
      expect(profiles.any((p) => p.contains('<string>$scheme</string>')), isTrue, reason: scheme);
    }
  });
}

int _occurrences(String source, String value) => RegExp(RegExp.escape(value)).allMatches(source).length;
