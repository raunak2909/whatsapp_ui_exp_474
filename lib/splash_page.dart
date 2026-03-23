import 'dart:async';

import 'package:flutter/material.dart';
import 'package:whatsapp_ui_exp_474/app_routes.dart';

class SplashPage extends StatefulWidget {


  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {

  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 2), (){
      Navigator.pushReplacementNamed(context, AppRoutes.wallPaperListHome);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FlutterLogo(
              size: 200,
            ),
            Text('Walcano', style: TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: Colors.black
            ),)
          ],
        ),
      ),
    );
  }
}
