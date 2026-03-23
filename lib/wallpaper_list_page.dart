import 'package:flutter/material.dart';
import 'package:whatsapp_ui_exp_474/app_constants.dart';
import 'package:whatsapp_ui_exp_474/app_routes.dart';
import 'package:whatsapp_ui_exp_474/wallpaper_detail_page.dart';

class WallpaperListPage extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Wallpapers')),
      body: Padding(
        padding: const EdgeInsets.all(11.0),
        child: GridView.builder(
          itemCount: AppConstants.mWallpapers.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 16 / 9,
            mainAxisSpacing: 11,
            crossAxisSpacing: 11,
          ),
          itemBuilder: (_, index) {
            return InkWell(
              onTap: () {
                /*Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => WallpaperDetailPage(
                      index: index,
                      *//*title: AppConstants.mWallpapers[index]['title'],
                      url: AppConstants.mWallpapers[index]['url'],*//*
                    ),
                  ),
                );*/

                Navigator.pushNamed(context, AppRoutes.wallPaperDetail, arguments: {
                  "currIndex" : index,
                });
              },
              child: Hero(
                tag: index,
                child: Material(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(21),
                      image: DecorationImage(
                        image: NetworkImage(AppConstants.mWallpapers[index]["url"]),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        AppConstants.mWallpapers[index]["title"],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
