import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:pocket_wallet/shell/app/pocket_wallet_app.dart';
import 'package:pocket_wallet/shell/di/app_module.dart';
import 'package:pocket_wallet/shell/di/service_locator_impl.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  initDependencies(ServiceLocatorImpl());
  runApp(const PocketWalletApp());
}
