import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:livescoreapp/fcm_utils.dart';
import 'package:livescoreapp/firebase_options.dart';
import 'package:livescoreapp/my_app.dart';

Future<void> main() async {
  // Ensure initialization
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // pass all uncaught 'fatal' errors from the framework to crashltics
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;

  // pass uncaught asynchronous errors that aren't handled by the Flutter framwork to crashlytics

  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };

  await FcmUtils.initialize();

  runApp(MyApp());
}
