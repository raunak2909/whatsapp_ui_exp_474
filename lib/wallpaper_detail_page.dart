import 'package:flutter/material.dart';
import 'package:whatsapp_ui_exp_474/app_constants.dart';

class WallpaperDetailPage extends StatelessWidget {
  //String title, url;
  int index;
  WallpaperDetailPage({this.index = 0});

  @override
  Widget build(BuildContext context) {

    Map<String, dynamic> data = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    index = data["currIndex"];
    return Scaffold(
      appBar: AppBar(title: Text(AppConstants.mWallpapers[index]["title"])),
      body: Hero(
        tag: index,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(AppConstants.mWallpapers[index]["url"]),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
