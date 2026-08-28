import 'package:flutter/material.dart';
import 'package:pocket_wallet/core/constants/app_constants.dart';
import 'package:pocket_wallet/shell/utils/app_util.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppConstants.appName,
          style: TextStyle(fontSize: AppUtil.sp(18)),
        ),
      ),
      body: Center(
        child: Text(
          AppConstants.appName,
          style: TextStyle(fontSize: AppUtil.sp(24)),
        ),
      ),
    );
  }
}
