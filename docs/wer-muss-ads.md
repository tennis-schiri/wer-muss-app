# Wer muss?! – AdMob development
Production advertising remains disabled. The start screen supports an explicitly enabled debug-only Google sample banner. No banner is mounted on the game screen.

Before running on a device, generate the platform projects and configure the Google sample application IDs in Info.plist (GADApplicationIdentifier: ca-app-pub-3940256099942544~1458002511) and AndroidManifest.xml (application metadata com.google.android.gms.ads.APPLICATION_ID: ca-app-pub-3940256099942544~3347511713). Then run flutter run --dart-define=JUXILO_TEST_ADS=true.

Do not enable test ads for public builds. Complete audience classification, UMP consent and privacy options, app-ads.txt, store disclosures, purchase and restore logic, and device tests before production advertising. Production IDs are configured separately at release. The browser demo remains ad-free.
