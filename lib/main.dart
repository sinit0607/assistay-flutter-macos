import 'package:app_di/app_di.dart';
import 'package:app_router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';
import 'core/di.dart';
import 'core/routes/routes.dart';
import 'state/app/app_bloc.dart';
import 'state/app_constants/app_constants_bloc.dart';
import 'package:qlib/qlib.dart';
import 'core/theme/app_theme.dart';
import 'localization/app_localizations.dart';
import 'push/q_push.dart'; // ks-push (ORDER #37 P5)
void main() async {
WidgetsFlutterBinding.ensureInitialized();
QMapTileUrlBuilder.configureApiKeys(
  webKey: '',
  androidKey: '',
  iosKey: '',
);
SystemChrome.setSystemUIOverlayStyle(
const SystemUiOverlayStyle(
statusBarColor: Colors.white,
statusBarIconBrightness: Brightness.dark,
),
);
HydratedBloc.storage = await HydratedStorage.build(
  storageDirectory: kIsWeb
      ? HydratedStorageDirectory.web
      : HydratedStorageDirectory((await getApplicationDocumentsDirectory()).path),
);
initializeAppRouter();
setupDependencies();
// Scan Barcode (PK-003) and anything else that presents UI from a bloc
// handler needs a navigator; reuse the router's context-less navigation key.
qSetRootNavigatorKey(di.get<AppRouter>().navigatorKey);
initDateTimePicker(contextProvider: () => di.get<AppRouter>().navigatorKey.currentContext);
// App Shortcuts (DP-019): capture the shortcut that launched/resumed the app
// (into qlib's appShortcutLaunch notifier) and deep-link to its route in-app.
// The jump is deferred to the first frame so the router is attached first.
initAppShortcutLauncher(
  onNavigate: (route) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      di.get<AppRouter>().jump(route);
    });
    // Guarantee a frame is produced so the post-frame jump runs even on an
    // otherwise-idle launch (addPostFrameCallback does not itself schedule one).
    WidgetsBinding.instance.ensureVisualUpdate();
  },
);
// Dynamic App Icon (DP-018): re-evaluate any persisted icon schedule so a
// window that opened/closed while the app was not running applies on launch.
initDynamicAppIconScheduler();
// Local Notification (DP-010): wire the tap listener at startup so a tap that
// launches the app from terminated state reaches localNotificationTap too.
initLocalNotificationTaps();
// Request App Review (DP-006): count this launch and record the install date,
// so the CMS trigger conditions (min sessions / days since install) can be met.
initAppReviewSession();
// Initialize localization with CMS languages and translations
await QLocalization.instance.init(
  defaultLocale: AppLocalizations.defaultLocale,
  supportedLocales: AppLocalizations.supportedLocales,
  supportedLanguages: AppLocalizations.supportedLanguages,
  translations: AppLocalizations.translations,
);
// Push (ORDER #37 P5): not awaited, so push never delays the first frame.
QPush.start();
runApp(const MyApp());
}

class MyApp extends StatelessWidget {
const MyApp({super.key});

@override
Widget build(BuildContext context) {
return QMultiBlocProvider(
providers: [
QBlocProvider<AppBloc>(
  create: (context) => di.get<AppBloc>(),
  ),
  QBlocProvider<AppConstantsBloc>(
    create: (context) => di.get<AppConstantsBloc>(),
    ),
    ],
    child: QLocalizationBuilder(
      builder: (context, currentLocale) => MaterialApp.router(
        locale: currentLocale,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
    theme: AppThemes.lightTheme,
    darkTheme: AppThemes.darkTheme,
    themeMode: ThemeMode.system,
    debugShowCheckedModeBanner: false,
    routerConfig: di.get<AppRouter>().config,
    builder: (context, child) => QToastOverlay(
      child: QAudioRecorderOverlay(
        child: child ?? const SizedBox.shrink(),
      ),
    ),
      ),
    ),
  );
}
}