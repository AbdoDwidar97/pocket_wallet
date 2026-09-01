import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:pocket_wallet/shell/app/pocket_wallet_app.dart';
import 'package:pocket_wallet/shell/di/app_module.dart';
import 'package:pocket_wallet/shell/di/service_locator_impl.dart';

final sLocator = ServiceLocatorImpl();

Future<void> main() async
{
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await Firebase.initializeApp();
  await GoogleSignIn.instance.initialize();
  initDependencies(sLocator);
  runApp(PocketWalletApp());
}
