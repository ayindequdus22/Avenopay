import 'package:avenopay/gen/assets.gen.dart';
import 'package:avenopay/utils/color_utils.dart';
import 'package:avenopay/utils/route_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2000), () {
      Get.offAllNamed(RouteConstants.DASHBOARD);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtils.SplashColor,
      body: SafeArea(
        child: Center(
          child: Image.asset(
            Assets.avenotrust_splash,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
