import 'package:deeplink_x/deeplink_x.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('typed actions retain destination identity and reject malformed fields', () {
    expect(Komoot.openTour(tourId: '1234').website, Uri.parse('https://www.komoot.com/tour/1234'));
    expect(() => Komoot.openTour(tourId: '../bad'), throwsArgumentError);
    expect(Strava.openRoute(routeId: '1234').website, Uri.parse('https://www.strava.com/routes/1234'));
    expect(() => Strava.openRoute(routeId: '../bad'), throwsArgumentError);
    expect(Strava.openActivity(activityId: '1234').website, Uri.parse('https://www.strava.com/activities/1234'));
    expect(() => Strava.openActivity(activityId: '../bad'), throwsArgumentError);
    expect(GaiaGps.openPublicMap(shareId: 'example').website, Uri.parse('https://www.gaiagps.com/public/example/'));
    expect(() => GaiaGps.openPublicMap(shareId: '../bad'), throwsArgumentError);
    expect(
      AllTrails.openTrail(country: 'us', state: 'california', trail: 'example').website,
      Uri.parse('https://www.alltrails.com/trail/us/california/example'),
    );
    expect(() => AllTrails.openTrail(country: '../bad', state: 'california', trail: 'example'), throwsArgumentError);
  });
}
